/**
 * Rate limiting simple en mémoire pour les API routes.
 * Sur Vercel serverless, chaque instance a son propre store,
 * mais cela limite déjà les abus par instance.
 *
 * Pour une protection plus robuste, utiliser Upstash Redis (Vercel KV).
 */
import { NextResponse } from "next/server";
import { getClientIP } from "@/lib/meditike/session";

interface RateLimitEntry {
  count: number;
  resetAt: number;
}

const store = new Map<string, RateLimitEntry>();

interface RateLimitOptions {
  /** Fenêtre en millisecondes */
  windowMs: number;
  /** Nombre max de requêtes dans la fenêtre */
  max: number;
}

interface RateLimitResult {
  allowed: boolean;
  remaining: number;
  resetAt: number;
}

/**
 * Vérifie le rate limit pour un identifiant donné.
 * @param identifier IP ou userId
 * @param options windowMs + max
 * @returns { allowed, remaining, resetAt }
 */
export function rateLimit(
  identifier: string,
  options: RateLimitOptions = { windowMs: 60 * 1000, max: 30 }
): RateLimitResult {
  const now = Date.now();
  const entry = store.get(identifier);

  // Si pas d'entrée ou fenêtre expirée → nouveau compteur
  if (!entry || entry.resetAt < now) {
    const resetAt = now + options.windowMs;
    store.set(identifier, { count: 1, resetAt });
    return { allowed: true, remaining: options.max - 1, resetAt };
  }

  // Incrémenter
  entry.count++;
  store.set(identifier, entry);

  if (entry.count > options.max) {
    return { allowed: false, remaining: 0, resetAt: entry.resetAt };
  }

  return {
    allowed: true,
    remaining: options.max - entry.count,
    resetAt: entry.resetAt,
  };
}

/** Récupère l'identifiant pour le rate limit (IP ou session) */
export function getRateLimitIdentifier(req: Request, sessionUserId?: string): string {
  if (sessionUserId) return `user:${sessionUserId}`;
  return `ip:${getClientIP(req)}`;
}

/**
 * Contrôle de débit « prêts à l'emploi » pour les routes : renvoie une réponse 429
 * (avec Retry-After) si la limite est dépassée, sinon null.
 * @param scope préfixe distinct par route (ex. "import", "settings")
 */
export function rateLimitResponse(
  req: Request,
  sessionUserId: string | undefined,
  max: number,
  windowMs: number = 60 * 1000,
  scope: string = "default"
): NextResponse | null {
  const result = rateLimit(`${scope}:${getRateLimitIdentifier(req, sessionUserId)}`, { windowMs, max });
  if (result.allowed) return null;
  return NextResponse.json(
    { error: "Trop de requêtes. Réessayez dans un instant." },
    {
      status: 429,
      headers: { "Retry-After": String(Math.max(1, Math.ceil((result.resetAt - Date.now()) / 1000))) },
    }
  );
}

/**
 * Protection CSRF défensive pour les routes mutatives authentifiées par cookie :
 * si un en-tête Origin est présent, il doit désigner le même hôte que la requête.
 * (SameSite=Lax bloque déjà les POST cross-site dans les navigateurs récents.)
 */
export function assertSameOrigin(req: Request): NextResponse | null {
  const origin = req.headers.get("origin");
  if (!origin) return null;
  try {
    if (new URL(origin).host === req.headers.get("host")) return null;
  } catch {
    /* origine malformée */
  }
  return NextResponse.json({ error: "Origine non autorisée" }, { status: 403 });
}

/** Nettoie périodiquement les entrées expirées (toutes les 5 minutes) */
if (typeof setInterval !== "undefined") {
  setInterval(() => {
    const now = Date.now();
    for (const [key, entry] of store.entries()) {
      if (entry.resetAt < now) store.delete(key);
    }
  }, 5 * 60 * 1000).unref?.();
}
