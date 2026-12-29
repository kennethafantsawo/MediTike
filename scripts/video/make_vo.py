#!/usr/bin/env python3
"""
MediTike film — voix-off française (voix neurale Microsoft via edge-tts).
Génère un MP3 par segment, mesure la durée réelle de chacun et écrit
`timeline.json` : les durées de voix pilotent toute la timeline du film.
"""
import asyncio, json, subprocess, sys
from pathlib import Path

try:
    import edge_tts
except ImportError:
    sys.exit("pip install edge-tts")

OUT = Path(__file__).parent / "vo"
OUT.mkdir(exist_ok=True)

VOICE = "fr-FR-YvetteNeural"
RATE = "-4%"       # léger ralentissement : gravité, clarté
PITCH = "+0Hz"

# Narration — textes courts, une idée par phrase (typographie cinétique).
# L'orthographe est adaptée à la prononciation (chiffres en lettres, marque).
SEGMENTS = [
    # id, texte
    ("s0_hook",     "Lomé, vingt-trois heures quarante-sept. Votre enfant a de la fièvre."),
    ("s1_problem",   "La pharmacie du quartier est fermée. Où trouver le médicament, à cette heure-ci ?"),
    ("s2_reveal",   "Méditik. La santé, au bon endroit."),
    ("s3a_search",  "Recherchez votre médicament par son nom, son principe actif ou sa marque. "
                    "Méditik scanne en direct les officines partenaires et vous montre où il est disponible, "
                    "avec son prix exact en francs CFA."),
    ("s3b_duty",    "Besoin d'une pharmacie de garde ce soir ? Elles sont toutes là, en temps réel."),
    ("s3c_request", "Médicament introuvable ? Une seule demande suffit. "
                    "Tous les pharmaciens partenaires sont notifiés."),
    ("s3d_answer",  "Ils répondent en quelques minutes. Vous choisissez, vous appelez, "
                    "ou vous écrivez sur WhatsApp. Et vous repartez avec votre traitement."),
    ("s4_trust",    "Vos données restent les vôtres. Prescriptions protégées, et effacées après soixante-douze heures."),
    ("s5_cta",      "Méditik. Téléchargez l'application, ou rendez-vous sur méditik point vercel point app."),
]


def duration(path: Path) -> float:
    out = subprocess.check_output([
        "ffprobe", "-v", "error", "-show_entries", "format=duration",
        "-of", "csv=p=0", str(path)
    ])
    return round(float(out.decode().strip()), 3)


async def synth(seg_id: str, text: str) -> dict:
    mp3 = OUT / f"{seg_id}.mp3"
    wav = OUT / f"{seg_id}.wav"
    if not mp3.exists():
        com = edge_tts.Communicate(text, VOICE, rate=RATE, pitch=PITCH)
        await com.save(str(mp3))
    # WAV 48 kHz mono pour le mixage ffmpeg
    subprocess.run([
        "ffmpeg", "-y", "-v", "error", "-i", str(mp3),
        "-ar", "48000", "-ac", "1", str(wav)
    ], check=True)
    return {"id": seg_id, "text": text, "dur": duration(wav), "file": wav.name}


async def main():
    results = []
    for sid, text in SEGMENTS:
        r = await synth(sid, text)
        print(f"{r['id']:12s} {r['dur']:6.2f}s  {text[:60]}")
        results.append(r)
    total = sum(r["dur"] for r in results)
    (OUT.parent / "timeline.json").write_text(
        json.dumps({"voice": VOICE, "rate": RATE, "segments": results, "vo_total": round(total, 3)},
                   ensure_ascii=False, indent=2))
    print(f"\nTotal voix-off : {total:.1f}s")


asyncio.run(main())
