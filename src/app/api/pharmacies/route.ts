import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";

/**
 * GET /api/pharmacies — liste les pharmacies actives, filtre optionnel ?city= / ?district= / ?q=
 *
 * Aligné sur le schéma Prisma (Pharmacy + PharmacyDuty). Les champs absents du
 * schéma (horaires d'ouverture, stock, 24/24) ne sont pas inventés : valeurs
 * neutres (false / 0 / null) pour conserver la forme attendue par le client.
 */
export async function GET(req: NextRequest) {
  try {
    const { searchParams } = new URL(req.url);
    const city = searchParams.get("city");
    const district = searchParams.get("district");
    const q = searchParams.get("q");
    const limit = Math.min(parseInt(searchParams.get("limit") || "50"), 100);

    const where: any = { isActive: true };
    if (city && city !== "all") where.city = { contains: city, mode: "insensitive" };
    if (district && district !== "all") where.district = { contains: district, mode: "insensitive" };
    if (q) {
      where.OR = [
        { name: { contains: q, mode: "insensitive" } },
        { address: { contains: q, mode: "insensitive" } },
        { district: { contains: q, mode: "insensitive" } },
        { city: { contains: q, mode: "insensitive" } },
      ];
    }

    const now = new Date();
    const [pharmacies, duties] = await Promise.all([
      db.pharmacy.findMany({
        where,
        take: limit,
        orderBy: [{ name: "asc" }],
      }),
      db.pharmacyDuty.findMany({
        where: {
          pharmacyId: { not: null },
          weekStart: { lte: now },
          weekEnd: { gt: now },
        },
        select: { pharmacyId: true, weekStart: true, weekEnd: true },
      }),
    ]);

    const dutyByPharmacy = new Map<string, { weekStart: Date; weekEnd: Date }>();
    for (const d of duties) {
      if (d.pharmacyId) dutyByPharmacy.set(d.pharmacyId, { weekStart: d.weekStart, weekEnd: d.weekEnd });
    }

    const result = pharmacies.map((p) => {
      const duty = dutyByPharmacy.get(p.id);
      return {
        id: p.id,
        name: p.name,
        phone: p.phone1,
        whatsapp: p.whatsapp,
        address: p.address ?? "",
        city: p.city,
        district: p.district ?? undefined,
        latitude: null,
        longitude: null,
        openingHours: null,
        isOpen24h: false,
        inStockCount: 0,
        onDuty: !!duty,
      };
    });

    return NextResponse.json({ pharmacies: result, total: result.length });
  } catch (err: any) {
    console.error("[pharmacies] error:", err);
    return NextResponse.json({ error: err?.message || "Erreur serveur" }, { status: 500 });
  }
}
