import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { requireAdmin, logAdminAction } from "@/lib/meditike/admin-guard";
import { parseDutyFile, ParsedDutyFile } from "@/lib/meditike/duty-parser";
import { UPLOADS_DIR } from "@/lib/meditike/config";
import fs from "fs/promises";
import path from "path";

/**
 * POST /api/admin/import — importe un fichier xlsx ou json de pharmacies de garde
 * Body: multipart/form-data avec champ "file"
 *
 * Le fichier est:
 * - Sauvegardé dans /uploads/duty/ pour archive
 * - Parsé (xlsx ou json selon l'extension)
 * - Les semaines sont AJOUTÉES à la liste existante (aucune suppression):
 *     • une entrée déjà présente (même nom + même semaine) est mise à jour
 *     • une entrée inconnue est insérée à la suite des existantes
 *   Les anciennes semaines déjà en base sont donc conservées, et les
 *   nouvelles semaines s'ajoutent à la fin de la liste.
 *
 * Réponse: { ok, fileName, weeksImported, pharmaciesImported, pharmaciesCreated,
 *            pharmaciesUpdated, duplicatesIgnored, errors[] }
 */
export async function POST(req: NextRequest) {
  const guard = await requireAdmin();
  if (!guard.ok) return guard.response;

  try {
    const formData = await req.formData();
    const file = formData.get("file") as File | null;
    if (!file) {
      return NextResponse.json({ error: "Aucun fichier fourni" }, { status: 400 });
    }

    // Validation extension
    const lower = file.name.toLowerCase();
    if (!lower.endsWith(".xlsx") && !lower.endsWith(".xls") && !lower.endsWith(".json")) {
      return NextResponse.json(
        { error: "Format non supporté. Utilisez .xlsx, .xls ou .json" },
        { status: 400 }
      );
    }

    // Sauvegarder le fichier pour archive
    const archiveDir = path.join(UPLOADS_DIR, "duty");
    await fs.mkdir(archiveDir, { recursive: true });
    const timestamp = new Date().toISOString().replace(/[:.]/g, "-");
    const archiveName = `${timestamp}_${file.name.replace(/[^\w.-]/g, "_")}`;
    const archivePath = path.join(archiveDir, archiveName);
    const buffer = Buffer.from(await file.arrayBuffer());
    await fs.writeFile(archivePath, buffer);

    // Parser le fichier
    let parsed: ParsedDutyFile;
    try {
      parsed = parseDutyFile(archivePath, file.name);
    } catch (e: any) {
      return NextResponse.json(
        { error: `Erreur de parsing: ${e.message}` },
        { status: 400 }
      );
    }

    if (parsed.weeks.length === 0) {
      return NextResponse.json(
        { error: "Aucune semaine détectée dans le fichier." },
        { status: 400 }
      );
    }

    // Insérer en DB — MODE AJOUT : rien n'est supprimé, les nouvelles
    // semaines s'ajoutent à la suite des anciennes.
    let weeksImported = 0;
    let pharmaciesImported = 0;
    let pharmaciesCreated = 0;
    let pharmaciesUpdated = 0;
    let duplicatesIgnored = 0;
    const errors: string[] = [];

    // Index des pharmacies enregistrées (nom normalisé → id), une seule requête
    // pour tout l'import. Comparaison insensible à la casse faite en JS :
    // portable SQLite (sandbox/Android) et PostgreSQL (production Supabase).
    const registeredPharmacies = await db.pharmacy.findMany({
      select: { id: true, name: true },
    });
    const pharmacyByName = new Map(
      registeredPharmacies.map((p) => [p.name.trim().toLowerCase(), p.id])
    );

    for (const week of parsed.weeks) {
      try {
        // Entrées de garde déjà présentes pour cette semaine (une seule requête).
        // Elles sont mises à jour si le fichier les contient à nouveau ;
        // celles absentes du fichier sont conservées telles quelles.
        const existingEntries = await db.pharmacyDuty.findMany({
          where: { weekStart: week.weekStart },
          select: { id: true, name: true, pharmacyId: true },
        });
        const dutyByName = new Map(
          existingEntries.map((e) => [e.name.trim().toLowerCase(), e])
        );
        // Noms déjà traités dans CE fichier pour cette semaine
        // (protège contre les doublons au sein du fichier, au 1er import
        // comme au re-import : seule la première occurrence est retenue)
        const seenInFile = new Set<string>();

        for (const pharma of week.pharmacies) {
          const key = pharma.name.trim().toLowerCase();

          if (seenInFile.has(key)) {
            // Doublon au sein du fichier : déjà traité, on ignore
            duplicatesIgnored++;
            continue;
          }
          seenInFile.add(key);

          const linkedPharmacyId = pharmacyByName.get(key) || null;
          const existingDuty = dutyByName.get(key);

          if (existingDuty) {
            // Entrée déjà présente pour cette semaine : on met à jour ses infos
            await db.pharmacyDuty.update({
              where: { id: existingDuty.id },
              data: {
                pharmacyId: linkedPharmacyId || existingDuty.pharmacyId,
                name: pharma.name,
                address: pharma.address,
                phone1: pharma.phone1,
                phone2: pharma.phone2,
                weekStart: week.weekStart,
                weekEnd: week.weekEnd,
                sourceFile: file.name,
              },
            });
            pharmaciesUpdated++;
          } else {
            // Nouvelle entrée : AJOUT à la suite de la liste existante
            await db.pharmacyDuty.create({
              data: {
                pharmacyId: linkedPharmacyId,
                name: pharma.name,
                address: pharma.address,
                phone1: pharma.phone1,
                phone2: pharma.phone2,
                weekStart: week.weekStart,
                weekEnd: week.weekEnd,
                sourceFile: file.name,
              },
            });
            pharmaciesCreated++;
          }
          pharmaciesImported++;
        }
        weeksImported++;
      } catch (e: any) {
        errors.push(`Semaine ${week.weekLabel}: ${e.message}`);
      }
    }

    await logAdminAction(
      guard.session.userId,
      "import_duty",
      {
        fileName: file.name,
        weeksImported,
        pharmaciesImported,
        pharmaciesCreated,
        pharmaciesUpdated,
        duplicatesIgnored,
        errorsCount: errors.length,
      },
      req
    );

    return NextResponse.json({
      ok: true,
      fileName: file.name,
      archiveName,
      weeksImported,
      pharmaciesImported,
      pharmaciesCreated,
      pharmaciesUpdated,
      duplicatesIgnored,
      errors,
      parsed: {
        fileName: parsed.fileName,
        importedAt: parsed.importedAt,
        totalPharmacies: parsed.totalPharmacies,
        weeksPreview: parsed.weeks.map((w) => ({
          weekStart: w.weekStart,
          weekEnd: w.weekEnd,
          weekLabel: w.weekLabel,
          pharmaciesCount: w.pharmacies.length,
        })),
      },
    });
  } catch (err: any) {
    console.error("[admin import] error:", err);
    return NextResponse.json(
      { error: err?.message || "Erreur serveur" },
      { status: 500 }
    );
  }
}
