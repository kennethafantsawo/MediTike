/**
 * Helper admin: vérifie la session, le rôle admin et l'origine de la requête.
 * À appeler au début de chaque route admin, en passant `req` sur les routes
 * qui modifient des données (protection CSRF défensive).
 */
import { getSession, getClientIP } from "@/lib/meditike/session";
import { assertSameOrigin } from "@/lib/meditike/rate-limit";
import { NextResponse } from "next/server";
import { db } from "@/lib/db";

export async function requireAdmin(req?: Request) {
  if (req) {
    const originError = assertSameOrigin(req);
    if (originError) return { ok: false as const, response: originError };
  }
  const session = await getSession();
  if (!session) {
    return {
      ok: false as const,
      response: NextResponse.json({ error: "Non authentifié" }, { status: 401 }),
    };
  }
  if (session.role !== "admin") {
    return {
      ok: false as const,
      response: NextResponse.json({ error: "Accès refusé" }, { status: 403 }),
    };
  }
  return { ok: true as const, session };
}

export async function logAdminAction(
  adminId: string,
  action: string,
  details: any = null,
  req?: Request
) {
  try {
    await db.auditLog.create({
      data: {
        adminId,
        action,
        details: details ? JSON.stringify(details).slice(0, 2000) : null,
        ip: req ? getClientIP(req) : null,
      },
    });
  } catch (e) {
    console.error("[audit log] failed:", e);
  }
}
