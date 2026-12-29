/**
 * Résolution centralisée des secrets — utilisable en Node ET dans le proxy (edge).
 *
 * Règle : en production, AUCUN secret de repli. Une variable d'environnement
 * manquante désactive la fonctionnalité (fail closed) au lieu d'exposer un
 * secret public lisible par quiconque a accès au code source.
 */
export const IS_PROD = process.env.NODE_ENV === "production";

const DEV_SESSION_SECRET = "meditike-dev-secret-change-in-production-please-use-strong-secret-2024";
const DEV_ADMIN_PATH = "admin-secret-dev-2024";
const DEV_CRON_SECRET = "meditike-cron-secret-dev";

const warned = new Set<string>();
function warnOnce(key: string, msg: string) {
  if (warned.has(key)) return;
  warned.add(key);
  console.error(`[security] ${msg}`);
}

/** Secret de signature des sessions (HMAC). Production : MEDITIKE_SESSION_SECRET (>= 32 caractères) obligatoire. */
export function getSessionSecret(): string {
  const s = process.env.MEDITIKE_SESSION_SECRET;
  if (s && s.length >= 32) return s;
  if (IS_PROD) {
    warnOnce("session", "MEDITIKE_SESSION_SECRET manquant ou trop court (< 32) : sessions et reçus désactivés. Définissez-la dans Vercel.");
    return "";
  }
  return DEV_SESSION_SECRET;
}

/** Secret précédent (rotation sans coupure). */
export function getPreviousSessionSecret(): string | null {
  const s = process.env.MEDITIKE_SESSION_SECRET_PREV;
  return s && s.length >= 32 ? s : null;
}

let adminPathCache: string | null = null;
/** Chemin admin secret. Production : MEDITIKE_ADMIN_PATH (>= 12 caractères) obligatoire, sinon chemin aléatoire par instance (admin injoignable). */
export function getAdminPath(): string {
  if (adminPathCache) return adminPathCache;
  const env = process.env.MEDITIKE_ADMIN_PATH;
  if (env && env.length >= 12) {
    adminPathCache = env;
  } else if (IS_PROD) {
    const random = globalThis.crypto?.randomUUID?.() ?? Math.random().toString(36).slice(2);
    adminPathCache = `admin-${random}`;
    warnOnce("admin-path", "MEDITIKE_ADMIN_PATH manquant ou trop court (< 12) : l'URL admin est injoignable sur cette instance. Définissez-la dans Vercel.");
  } else {
    adminPathCache = DEV_ADMIN_PATH;
  }
  return adminPathCache;
}

/** Secret des cron jobs. Production : CRON_SECRET obligatoire, sinon les crons répondent 401. */
export function getCronSecret(): string | null {
  const s = process.env.CRON_SECRET;
  if (s && s.length >= 16) return s;
  if (IS_PROD) {
    warnOnce("cron", "CRON_SECRET manquant ou trop court (< 16) : les routes cron répondront 401.");
    return null;
  }
  return DEV_CRON_SECRET;
}
