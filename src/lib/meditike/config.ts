/**
 * Configuration MediTike — chemins, limites et identifiants sensibles.
 * Aucun secret codé en dur : tout vient de l'environnement (voir lib/meditike/env.ts).
 */
import path from "path";
import { getAdminPath } from "@/lib/meditike/env";

// URL admin secrète — MEDITIKE_ADMIN_PATH en production (sinon chemin aléatoire : admin injoignable)
export const ADMIN_PATH = getAdminPath();
export const UPLOADS_DIR = path.join(process.cwd(), "uploads");
export const MAX_UPLOAD_SIZE = 2 * 1024 * 1024; // 2 Mo (photos)
export const MAX_IMPORT_SIZE = 5 * 1024 * 1024; // 5 Mo (fichiers de garde xlsx/json)

// Admin par défaut : uniquement via variables d'environnement, plus de mot de passe public.
export const DEFAULT_ADMIN = {
  phone: process.env.MEDITIKE_ADMIN_PHONE || "",
  password: process.env.MEDITIKE_ADMIN_PASSWORD || "",
  fullName: "Administrateur MediTike",
};
