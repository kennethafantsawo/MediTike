/**
 * Test fonctionnel — MODE AJOUT de l'import des pharmacies de garde.
 *
 * Réplique EXACTEMENT la boucle de src/app/api/admin/import/route.ts
 * (sans la couche Next/auth) et vérifie sur une base SQLite temporaire :
 *
 *   1. Les anciennes semaines déjà en base sont CONSERVÉES (aucune suppression)
 *   2. Les nouvelles semaines s'AJOUTENT à la suite des anciennes
 *   3. Une entrée déjà présente (même nom, casse différente) est MISE À JOUR
 *      (même ligne, id préservé) et non dupliquée
 *   4. Un doublon au sein du fichier est ignoré sans erreur
 *   5. Un re-import du même fichier ne crée AUCUN doublon
 *   6. Le lien vers la pharmacie enregistrée est établi
 *   7. La logique est portable SQLite (pas de `mode: "insensitive"`)
 *
 * Usage :
 *   DATABASE_URL="file:$PWD/db/test-import-append.db" node scripts/test-import-append.mjs
 */
import { PrismaClient } from "@prisma/client";

const db = new PrismaClient();

const d = (s) => new Date(`${s}T00:00:00.000Z`);

let failures = 0;
function assert(cond, label) {
  if (cond) {
    console.log(`  ✅ ${label}`);
  } else {
    failures++;
    console.error(`  ❌ ${label}`);
  }
}

/**
 * Copie conforme de la boucle d'insertion de la route
 * src/app/api/admin/import/route.ts (mode AJOUT).
 */
async function runImportLoop(fileName, parsed) {
  let weeksImported = 0;
  let pharmaciesImported = 0;
  let pharmaciesCreated = 0;
  let pharmaciesUpdated = 0;
  let duplicatesIgnored = 0;
  const errors = [];

  const registeredPharmacies = await db.pharmacy.findMany({
    select: { id: true, name: true },
  });
  const pharmacyByName = new Map(
    registeredPharmacies.map((p) => [p.name.trim().toLowerCase(), p.id])
  );

  for (const week of parsed.weeks) {
    try {
      const existingEntries = await db.pharmacyDuty.findMany({
        where: { weekStart: week.weekStart },
        select: { id: true, name: true, pharmacyId: true },
      });
      const dutyByName = new Map(
        existingEntries.map((e) => [
          e.name.trim().toLowerCase(),
          { id: e.id, pharmacyId: e.pharmacyId },
        ])
      );
      const seenInFile = new Set();

      for (const pharma of week.pharmacies) {
        const key = pharma.name.trim().toLowerCase();

        if (seenInFile.has(key)) {
          duplicatesIgnored++;
          continue;
        }
        seenInFile.add(key);

        const linkedPharmacyId = pharmacyByName.get(key) || null;
        const existingDuty = dutyByName.get(key);

        if (existingDuty) {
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
              sourceFile: fileName,
            },
          });
          pharmaciesUpdated++;
        } else {
          await db.pharmacyDuty.create({
            data: {
              pharmacyId: linkedPharmacyId,
              name: pharma.name,
              address: pharma.address,
              phone1: pharma.phone1,
              phone2: pharma.phone2,
              weekStart: week.weekStart,
              weekEnd: week.weekEnd,
              sourceFile: fileName,
            },
          });
          pharmaciesCreated++;
        }
        pharmaciesImported++;
      }
      weeksImported++;
    } catch (e) {
      errors.push(`Semaine ${week.weekLabel}: ${e.message}`);
    }
  }

  return {
    weeksImported,
    pharmaciesImported,
    pharmaciesCreated,
    pharmaciesUpdated,
    duplicatesIgnored,
    errors,
  };
}

async function main() {
  // ── Nettoyage de départ ──────────────────────────────────────
  await db.pharmacyDuty.deleteMany();
  await db.pharmacy.deleteMany();

  console.log("\n════ Setup : données EXISTANTES (ancienne liste) ════");
  const pharmacySante = await db.pharmacy.create({
    data: { name: "SANTE", address: "Près de NOPATO", phone1: "70 44 91 37" },
  });
  // Ancienne semaine (2e semestre 2026) — ne doit JAMAIS être supprimée
  await db.pharmacyDuty.create({
    data: {
      name: "PHARMACIE ANCIENNE",
      address: "Ancienne adresse",
      phone1: "90 00 00 00",
      weekStart: d("2026-07-06"),
      weekEnd: d("2026-07-13"),
      sourceFile: "ancien-fichier-2026.xlsx",
    },
  });
  // Semaine qui chevauche le fichier importé (déjà en base, casse différente)
  const existingSanteVie = await db.pharmacyDuty.create({
    data: {
      name: "SANTE VIE", // le fichier dira "sante vie" (minuscules)
      address: "Vieille adresse",
      phone1: "OLD-PHONE",
      weekStart: d("2027-01-04"),
      weekEnd: d("2027-01-11"),
      sourceFile: "ancien-fichier-2026.xlsx",
    },
  });
  console.log(`  Base initialisée : 1 pharmacie enregistrée, 2 entrées de garde (semaines 2026-07-06 et 2027-01-04)`);

  // ── Import n°1 : fichier avec 2 semaines + 1 doublon interne ──
  console.log("\n════ Import n°1 : 2 nouvelles semaines (dont 1 doublon dans le fichier) ════");
  const file1 = {
    weeks: [
      {
        weekStart: d("2027-01-04"),
        weekEnd: d("2027-01-11"),
        weekLabel: "04/01/2027 au 11/01/2027",
        pharmacies: [
          { name: "SANTE", address: "Près de NOPATO", phone1: "70 44 91 37", phone2: null },
          { name: "AKOFA", address: "Av. Maman N’Danida", phone1: "22 21 00 97", phone2: null },
          { name: "sante vie", address: "Nouvelle adresse", phone1: "NEW-PHONE-1", phone2: null },
          { name: "SANTE", address: "DOUBLON FICHIER", phone1: "00 00 00 00", phone2: null }, // doublon interne
        ],
      },
      {
        weekStart: d("2027-01-11"),
        weekEnd: d("2027-01-18"),
        weekLabel: "11/01/2027 au 18/01/2027",
        pharmacies: [
          { name: "CENTRE", address: "ASSIVITO", phone1: "91 03 83 83", phone2: null },
        ],
      },
    ],
  };

  const r1 = await runImportLoop("fichier-1.xlsx", file1);
  console.log(`  Résultat: ${JSON.stringify(r1)}`);

  assert(r1.weeksImported === 2, "2 semaines traitées");
  assert(r1.pharmaciesCreated === 3, "3 entrées créées (SANTE, AKOFA, CENTRE)");
  assert(r1.pharmaciesUpdated === 1, "1 entrée existante mise à jour (sante vie)");
  assert(r1.duplicatesIgnored === 1, "1 doublon interne ignoré");
  assert(r1.errors.length === 0, "aucune erreur");

  // Ancienne semaine conservée ?
  const oldWeek = await db.pharmacyDuty.findMany({ where: { weekStart: d("2026-07-06") } });
  assert(oldWeek.length === 1 && oldWeek[0].name === "PHARMACIE ANCIENNE", "l'ancienne semaine 2026-07-06 est INTACTE (rien n'a été supprimé)");

  // sante vie mis à jour, pas dupliqué, id préservé
  const week1 = await db.pharmacyDuty.findMany({ where: { weekStart: d("2027-01-04") } });
  assert(week1.length === 3, "semaine 2027-01-04 : 3 entrées (pas de doublon créé)");
  const santeVie = week1.find((e) => e.name.toLowerCase() === "sante vie");
  assert(
    santeVie && santeVie.id === existingSanteVie.id && santeVie.phone1 === "NEW-PHONE-1" && santeVie.address === "Nouvelle adresse",
    "'sante vie' (casse différente) : MISE À JOUR sur la même ligne (id + infos à jour)"
  );
  // Lien pharmacie enregistrée
  const sante = week1.find((e) => e.name === "SANTE");
  assert(sante && sante.pharmacyId === pharmacySante.id, "'SANTE' liée à la pharmacie enregistrée");

  // Ordre des semaines : anciennes d'abord, nouvelles à la fin
  const allWeeksAsc = (await db.pharmacyDuty.groupBy({ by: ["weekStart"], orderBy: { weekStart: "asc" } })).map((w) => w.weekStart.toISOString().slice(0, 10));
  assert(
    JSON.stringify(allWeeksAsc) === JSON.stringify(["2026-07-06", "2027-01-04", "2027-01-11"]),
    `ordre chronologique conservé, nouvelles semaines à la fin (${allWeeksAsc.join(", ")})`
  );

  // ── Import n°2 : re-import du MÊME fichier (mise à jour pure) ─
  console.log("\n════ Import n°2 : re-import du même fichier ════");
  const file2 = JSON.parse(JSON.stringify(file1));
  file2.weeks[0].pharmacies[2].phone1 = "NEW-PHONE-2"; // sante vie encore modifié
  const r2 = await runImportLoop("fichier-1.xlsx", file2);
  console.log(`  Résultat: ${JSON.stringify(r2)}`);
  assert(r2.pharmaciesCreated === 0, "re-import : 0 création");
  assert(r2.pharmaciesUpdated === 4, "re-import : 4 mises à jour (SANTE, AKOFA, sante vie, CENTRE)");
  assert(r2.duplicatesIgnored === 1, "re-import : doublon interne toujours ignoré");
  const santeAfterReimport = await db.pharmacyDuty.findFirst({ where: { weekStart: d("2027-01-04"), name: "SANTE" } });
  assert(santeAfterReimport.address === "Près de NOPATO", "re-import : le doublon n'a PAS écrasé la bonne adresse de SANTE");
  const totalAfterReimport = await db.pharmacyDuty.count();
  assert(totalAfterReimport === 5, `re-import : total toujours 5 entrées (2 anciennes + 3 nouvelles, aucun doublon en base) — trouvé ${totalAfterReimport}`);
  const santeVie2 = await db.pharmacyDuty.findUnique({ where: { id: existingSanteVie.id } });
  assert(santeVie2.phone1 === "NEW-PHONE-2", "re-import : infos bien rafraîchies");

  // ── Import n°3 : fichier avec UNE semaine supplémentaire ─────
  console.log("\n════ Import n°3 : fichier avec une semaine EN PLUS (26/01/2027) ════");
  const file3 = {
    weeks: [
      {
        weekStart: d("2027-01-25"),
        weekEnd: d("2027-02-01"),
        weekLabel: "25/01/2027 au 01/02/2027",
        pharmacies: [
          { name: "BISSA", address: "Marché Bissa", phone1: "90 11 11 11", phone2: null },
        ],
      },
    ],
  };
  const r3 = await runImportLoop("fichier-3.xlsx", file3);
  console.log(`  Résultat: ${JSON.stringify(r3)}`);
  const totalWeeks = await db.pharmacyDuty.groupBy({ by: ["weekStart"] });
  assert(totalWeeks.length === 4, `4 semaines distinctes en base (ancienne + 3 nouvelles) — trouvé ${totalWeeks.length}`);
  const allWeeksFinal = totalWeeks.map((w) => w.weekStart.toISOString().slice(0, 10)).sort();
  assert(allWeeksFinal[3] === "2027-01-25", "la semaine du 25/01/2027 s'est AJOUTÉE à la fin de la liste");
  const oldWeekFinal = await db.pharmacyDuty.findMany({ where: { weekStart: d("2026-07-06") } });
  assert(oldWeekFinal.length === 1, "l'ancienne liste est toujours intacte après les 3 imports");

  console.log(failures === 0 ? "\n🎉 TOUS LES TESTS PASSENT — mode AJOUT validé\n" : `\n💥 ${failures} test(s) en échec\n`);
  process.exit(failures === 0 ? 0 : 1);
}

main()
  .catch((e) => {
    console.error("Erreur fatale du test:", e);
    process.exit(1);
  })
  .finally(() => db.$disconnect());
