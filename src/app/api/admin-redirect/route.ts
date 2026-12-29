import { NextResponse } from "next/server";
import { getSession } from "@/lib/meditike/session";
import { getAdminPath } from "@/lib/meditike/env";

/**
 * GET /api/admin-redirect
 *
 * Redirige vers l'URL admin secrète si l'utilisateur connecté est admin.
 * L'URL admin n'est JAMAIS exposée côté client (dans le JS).
 * Seul le serveur connaît l'URL et fait la redirection.
 * Le chemin vient de MEDITIKE_ADMIN_PATH (aucun chemin public codé en dur).
 */
export async function GET(req: Request) {
  const session = await getSession();
  const base = baseUrl(req);
  if (!session || session.role !== "admin") {
    return NextResponse.redirect(new URL("/", base));
  }
  // Redirection 302 vers l'URL admin (l'URL n'apparaît pas dans le JS client)
  return NextResponse.redirect(`${base}/${getAdminPath()}`);
}

/** URL de base : NEXTAUTH_URL, sinon l'hôte de la requête (Vercel), sinon le domaine de production. */
function baseUrl(req: Request): string {
  const env = process.env.NEXTAUTH_URL;
  if (env) return env.replace(/\/$/, "");
  const host = req.headers.get("host");
  if (host) {
    const proto = req.headers.get("x-forwarded-proto") || "https";
    return `${proto}://${host}`;
  }
  return "https://medi-tike.vercel.app";
}
