/**
 * Session sécurisée — cookies HTTP-only signés HMAC-SHA256.
 * Standard: cookies SameSite=Lax, Secure en production, httpOnly.
 *
 * - Rotation des clés : clé actuelle + clé précédente (grace period)
 * - Expiration intégrée au token (24h, refresh automatique)
 * - Liaison au compte : le token porte l'empreinte du mot de passe et le rôle ;
 *   un mot de passe changé, un compte désactivé ou un rôle modifié invalide
 *   immédiatement la session (vérifié en base à chaque lecture).
 * - En production, aucun secret de repli (voir lib/meditike/env.ts).
 */
import { cookies } from "next/headers";
import crypto from "crypto";
import { db } from "@/lib/db";
import { getSessionSecret, getPreviousSessionSecret } from "@/lib/meditike/env";

const TOKEN_TTL = 24 * 60 * 60; // 24 heures (en secondes)
const REFRESH_BELOW = 60 * 60; // renouveler si < 1h restante
const PW_PRINT_LEN = 16; // longueur de l'empreinte du hash stockée dans le token

export type SessionRole = "client" | "pharmacist" | "admin";

export interface SessionPayload {
  userId: string;
  role: SessionRole;
  phone: string;
  fullName?: string;
  pharmacyId?: string | null;
  /** Empreinte du hash du mot de passe (liaison au compte) */
  pw?: string;
  issuedAt: number; // timestamp de création
  expiresAt: number; // timestamp d'expiration
}

const pwPrint = (passwordHash: string) => passwordHash.slice(0, PW_PRINT_LEN);

function sign(payload: SessionPayload, secret: string): string {
  if (!secret) throw new Error("Secret de session non configuré (MEDITIKE_SESSION_SECRET).");
  const data = Buffer.from(JSON.stringify(payload)).toString("base64url");
  const sig = crypto.createHmac("sha256", secret).update(data).digest("base64url");
  return `${data}.${sig}`;
}

function verifyWithKey(data: string, sig: string, secret: string): SessionPayload | null {
  try {
    const expectedSig = crypto.createHmac("sha256", secret).update(data).digest("base64url");
    if (sig.length !== expectedSig.length) return null;
    if (!crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expectedSig))) return null;
    const payload = JSON.parse(Buffer.from(data, "base64url").toString("utf-8")) as SessionPayload;
    if (typeof payload?.userId !== "string" || typeof payload?.expiresAt !== "number") return null;
    return payload;
  } catch {
    return null;
  }
}

function verify(token: string): SessionPayload | null {
  const [data, sig] = token.split(".");
  if (!data || !sig) return null;
  const current = getSessionSecret();
  let payload = current ? verifyWithKey(data, sig, current) : null;
  if (!payload) {
    const previous = getPreviousSessionSecret();
    if (!previous) return null;
    payload = verifyWithKey(data, sig, previous);
    if (!payload) return null;
  }
  const now = Math.floor(Date.now() / 1000);
  if (payload.expiresAt < now) return null; // Token expiré
  return payload;
}

const COOKIE_NAME = "mt_session";
const COOKIE_MAX_AGE = TOKEN_TTL; // cookie aligné sur la durée du token (24h)

async function writeCookie(token: string) {
  const store = await cookies();
  store.set({
    name: COOKIE_NAME,
    value: token,
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    maxAge: COOKIE_MAX_AGE,
    path: "/",
  });
}

/**
 * Crée la session à partir de l'état ACTUEL du compte en base (rôle, activation,
 * empreinte du mot de passe) : les données fournies par l'appelant ne font foi que
 * pour l'identifiant et le nom.
 */
export async function setSession(payload: Omit<SessionPayload, "issuedAt" | "expiresAt" | "pw" | "role"> & { role?: SessionRole }) {
  const user = await db.user.findUnique({
    where: { id: payload.userId },
    select: { id: true, role: true, phone: true, fullName: true, pharmacyId: true, passwordHash: true, isActive: true },
  });
  if (!user || user.isActive === false) {
    throw new Error("Compte indisponible");
  }
  const now = Math.floor(Date.now() / 1000);
  const fullPayload: SessionPayload = {
    userId: user.id,
    role: (user.role === "admin" || user.role === "pharmacist" ? user.role : "client"),
    phone: user.phone,
    fullName: user.fullName ?? undefined,
    pharmacyId: user.pharmacyId ?? null,
    pw: pwPrint(user.passwordHash),
    issuedAt: now,
    expiresAt: now + TOKEN_TTL,
  };
  await writeCookie(sign(fullPayload, getSessionSecret()));
}

/** Recharge l'état du compte et refuse la session si elle n'est plus valable. */
async function validateAgainstDb(payload: SessionPayload): Promise<SessionPayload | null> {
  const user = await db.user.findUnique({
    where: { id: payload.userId },
    select: { id: true, role: true, phone: true, fullName: true, pharmacyId: true, passwordHash: true, isActive: true },
  });
  const role = user && (user.role === "admin" || user.role === "pharmacist") ? user.role : user ? "client" : null;
  if (
    !user ||
    user.isActive === false ||
    role !== payload.role ||
    (payload.pw !== undefined && payload.pw !== pwPrint(user.passwordHash))
  ) {
    await clearSession();
    return null;
  }
  return {
    ...payload,
    role,
    phone: user.phone,
    fullName: user.fullName ?? undefined,
    pharmacyId: user.pharmacyId ?? null,
    pw: pwPrint(user.passwordHash),
  };
}

export async function getSession(): Promise<SessionPayload | null> {
  const store = await cookies();
  const token = store.get(COOKIE_NAME)?.value;
  if (!token) return null;

  const payload = verify(token);
  if (!payload) return null;

  const bound = await validateAgainstDb(payload);
  if (!bound) return null;

  // Auto-refresh : si le token expire dans moins de 1h, le renouveler
  const now = Math.floor(Date.now() / 1000);
  if (bound.expiresAt - now < REFRESH_BELOW) {
    const refreshed: SessionPayload = { ...bound, issuedAt: now, expiresAt: now + TOKEN_TTL };
    try {
      await writeCookie(sign(refreshed, getSessionSecret()));
    } catch {
      // secret non configuré : on continue avec le token valide jusqu'à expiration
    }
    return refreshed;
  }
  return bound;
}

export async function clearSession() {
  const store = await cookies();
  store.delete(COOKIE_NAME);
}

/** Récupère l'IP du client pour audit log. */
export function getClientIP(req: Request): string {
  const xff = req.headers.get("x-forwarded-for");
  if (xff) return xff.split(",")[0].trim();
  const xri = req.headers.get("x-real-ip");
  if (xri) return xri;
  return "unknown";
}

/**
 * Guide de rotation des clés :
 *
 * 1. Générer une nouvelle clé : openssl rand -hex 32
 * 2. Définir MEDITIKE_SESSION_SECRET_PREV = ancienne valeur de MEDITIKE_SESSION_SECRET
 * 3. Définir MEDITIKE_SESSION_SECRET = nouvelle clé (>= 32 caractères)
 * 4. Déployer — les anciens tokens restent valides (grace period) jusqu'à expiration
 * 5. Après 24h (TTL), supprimer MEDITIKE_SESSION_SECRET_PREV
 *
 * À faire tous les 3-6 mois ou après un incident de sécurité.
 */
