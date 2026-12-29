import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import bcrypt from "bcryptjs";
import { setSession } from "@/lib/meditike/session";
import { rateLimitResponse } from "@/lib/meditike/rate-limit";

/**
 * POST /api/seed-demo
 * Accès démo en un clic : crée (si besoin) un compte client « Visiteur Démo » et
 * ouvre une session. Compte sans aucun privilège, limité en débit, désactivable
 * avec MEDITIKE_DEMO_DISABLED=true.
 */
export async function POST(req: NextRequest) {
  try {
    if (process.env.MEDITIKE_DEMO_DISABLED === "true") {
      return NextResponse.json({ error: "Le mode démo est désactivé." }, { status: 403 });
    }
    const limited = rateLimitResponse(req, undefined, 5, 60 * 1000, "seed-demo");
    if (limited) return limited;

    const phone = "+22890000000";
    let user = await db.user.findUnique({ where: { phone } });
    if (!user) {
      const passwordHash = await bcrypt.hash("demo1234", 12);
      user = await db.user.create({
        data: {
          phone,
          passwordHash,
          fullName: "Visiteur Démo",
          role: "client",
        },
      });
    }
    // Le compte démo doit rester un simple client actif, sans privilège.
    if (user.role !== "client" || user.isActive === false) {
      return NextResponse.json({ error: "Le compte démo est indisponible." }, { status: 403 });
    }
    await setSession({
      userId: user.id,
      phone: user.phone,
      fullName: user.fullName ?? undefined,
      pharmacyId: null,
    });
    return NextResponse.json({
      ok: true,
      user: { id: user.id, phone: user.phone, fullName: user.fullName, role: user.role },
    });
  } catch (err: any) {
    console.error("[seed-demo] error:", err);
    return NextResponse.json({ error: err?.message || "Erreur serveur" }, { status: 500 });
  }
}
