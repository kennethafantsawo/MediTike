import { NextRequest, NextResponse } from "next/server";
import { normalizeSearch } from "@/lib/meditike/helpers";
import { rateLimitResponse } from "@/lib/meditike/rate-limit";
import { sanitizeRequestBody } from "@/lib/meditike/sanitizer";

/**
 * GET /api/medications?q=...&limit=...
 *   Suggestions de noms courants de médicaments (liste publique statique, filtrée
 *   par la saisie). Aucune donnée personnelle n'est utilisée ni exposée.
 *
 * POST /api/medications { query }
 *   Recherche de disponibilité. Aucun catalogue de stocks en direct n'est encore
 *   alimenté par les officines : la réponse le dit explicitement et oriente vers
 *   la demande aux pharmacies partenaires (/api/requests), qui elle est opérationnelle.
 */
const COMMON_MEDICATIONS: Array<[string, string, string]> = [
  ["Paracétamol 500 mg", "Paracétamol", "Antalgique"],
  ["Paracétamol 1 g", "Paracétamol", "Antalgique"],
  ["Paracétamol sirop enfant", "Paracétamol", "Antalgique"],
  ["Ibuprofène 400 mg", "Ibuprofène", "Anti-inflammatoire"],
  ["Aspirine 500 mg", "Acide acétylsalicylique", "Antalgique"],
  ["Diclofénac 50 mg", "Diclofénac", "Anti-inflammatoire"],
  ["Amoxicilline 500 mg", "Amoxicilline", "Antibiotique"],
  ["Amoxicilline sirop", "Amoxicilline", "Antibiotique"],
  ["Amoxicilline / Acide clavulanique", "Amoxicilline", "Antibiotique"],
  ["Azithromycine 500 mg", "Azithromycine", "Antibiotique"],
  ["Ciprofloxacine 500 mg", "Ciprofloxacine", "Antibiotique"],
  ["Cotrimoxazole 480 mg", "Sulfaméthoxazole / Triméthoprime", "Antibiotique"],
  ["Érythromycine 500 mg", "Érythromycine", "Antibiotique"],
  ["Ceftriaxone 1 g (injection)", "Ceftriaxone", "Antibiotique"],
  ["Artéméther / Luméfantrine", "Artéméther / Luméfantrine", "Antipaludique"],
  ["Artésunate 50 mg", "Artésunate", "Antipaludique"],
  ["Amodiaquine", "Amodiaquine", "Antipaludique"],
  ["Quinine 300 mg", "Quinine", "Antipaludique"],
  ["Primaquine", "Primaquine", "Antipaludique"],
  ["Métronidazole 250 mg", "Métronidazole", "Antiparasitaire"],
  ["Albendazole 400 mg", "Albendazole", "Antihelminthique"],
  ["Mébendazole 500 mg", "Mébendazole", "Antihelminthique"],
  ["Ivermectine 3 mg", "Ivermectine", "Antiparasitaire"],
  ["Cétirizine 10 mg", "Cétirizine", "Antihistaminique"],
  ["Loratadine 10 mg", "Loratadine", "Antihistaminique"],
  ["Dexaméthasone 0,5 mg", "Dexaméthasone", "Corticoïde"],
  ["Prednisolone 5 mg", "Prednisolone", "Corticoïde"],
  ["Salbutamol inhalateur", "Salbutamol", "Antiasthmatique"],
  ["Oméprazole 20 mg", "Oméprazole", "Protecteur gastrique"],
  ["Pantoprazole 40 mg", "Pantoprazole", "Protecteur gastrique"],
  ["Dompéridone 10 mg", "Dompéridone", "Antiémétique"],
  ["Lopéramide 2 mg", "Lopéramide", "Antidiarrhéique"],
  ["Sels de réhydratation orale (SRO)", "SRO", "Réhydratation"],
  ["Zinc 20 mg", "Sulfate de zinc", "Réhydratation"],
  ["Vitamine C 500 mg", "Acide ascorbique", "Vitamine"],
  ["Multivitamines", "Multivitamines", "Vitamine"],
  ["Fer / Acide folique", "Sulfate ferreux", "Supplément"],
  ["Vitamine B12", "Cyanocobalamine", "Vitamine"],
  ["Metformine 850 mg", "Metformine", "Antidiabétique"],
  ["Glibenclamide 5 mg", "Glibenclamide", "Antidiabétique"],
  ["Insuline rapide (injection)", "Insuline", "Antidiabétique"],
  ["Amlodipine 5 mg", "Amlodipine", "Antihypertenseur"],
  ["Énalapril 10 mg", "Énalapril", "Antihypertenseur"],
  ["Aténolol 50 mg", "Aténolol", "Antihypertenseur"],
  ["Furosémide 40 mg", "Furosémide", "Diurétique"],
  ["Hydrochlorothiazide 25 mg", "Hydrochlorothiazide", "Diurétique"],
  ["Simvastatine 20 mg", "Simvastatine", "Hypolipémiant"],
  ["Fluconazole 150 mg", "Fluconazole", "Antifongique"],
  ["Nystatine", "Nystatine", "Antifongique"],
  ["Clotrimazole crème", "Clotrimazole", "Antifongique"],
  ["Perméthrine 5 % crème", "Perméthrine", "Antiparasitaire"],
  ["Benzoate de benzyle 10 %", "Benzoate de benzyle", "Antiparasitaire"],
];

const MED_LOOKUP = COMMON_MEDICATIONS.map(([name, genericName, category]) => ({
  name, genericName, category, key: normalizeSearch(`${name} ${genericName}`),
}));

export async function GET(req: NextRequest) {
  try {
    const limited = rateLimitResponse(req, undefined, 120, 60 * 1000, "medications-get");
    if (limited) return limited;

    const { searchParams } = new URL(req.url);
    const q = (searchParams.get("q") || "").replace(/[^\p{L}\p{N}\s\/.,%-]/gu, "").slice(0, 60);
    const limitRaw = parseInt(searchParams.get("limit") || "10", 10);
    const limit = Math.min(Math.max(Number.isFinite(limitRaw) ? limitRaw : 10, 1), 20);

    const nq = normalizeSearch(q);
    const matches = (nq.length >= 2 ? MED_LOOKUP.filter((m) => m.key.includes(nq)) : []).slice(0, limit);

    return NextResponse.json({
      medications: matches.map(({ name, genericName, category }) => ({ id: null, name, genericName, category })),
      categories: Array.from(new Set(COMMON_MEDICATIONS.map((m) => m[2]))).sort(),
      total: matches.length,
      source: "common-catalog",
    });
  } catch (err: any) {
    console.error("[medications GET] error:", err);
    return NextResponse.json({ error: "Erreur serveur" }, { status: 500 });
  }
}

export async function POST(req: NextRequest) {
  try {
    const limited = rateLimitResponse(req, undefined, 30, 60 * 1000, "medications-post");
    if (limited) return limited;

    const body = sanitizeRequestBody(await req.json());
    const query = typeof body?.query === "string" ? body.query.replace(/[^\p{L}\p{N}\s\/.,%-]/gu, " ").trim().slice(0, 100) : "";
    if (!query) {
      return NextResponse.json({ error: "Veuillez saisir un médicament à rechercher." }, { status: 400 });
    }

    // Pas encore de catalogue de stocks en direct alimenté par les officines :
    // on ne renvoie jamais de fausse disponibilité. La demande aux pharmacies est le chemin réel.
    return NextResponse.json({
      query,
      medications: [],
      pharmacies: [],
      totalMatches: 0,
      liveStock: false,
      message:
        "La disponibilité en direct de ce médicament n'est pas encore renseignée par les officines. Lancez une demande : les pharmacies partenaires vous répondront en quelques minutes avec leur prix.",
    });
  } catch (err: any) {
    console.error("[medications POST] error:", err);
    return NextResponse.json({ error: "Erreur serveur" }, { status: 500 });
  }
}
