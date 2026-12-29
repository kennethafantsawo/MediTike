#!/usr/bin/env python3
"""
MediTike film — bande-son complète : musique synthétisée + SFX + voix-off.
- Musique : drone tendu → impact → nappe d'accords (D majeur add9) sur les démos,
  pulsation cardiaque (accroche), kick/hi-hat discrets (produit), arpèges.
- SFX : tic-tac d'horloge, frappes de clavier, clics, « ding » d'envoi, pops de
  notification, whooshs de transition, swell avant le logo.
- Voix-off : segments placés au début de chaque scène, musique atténuée (ducking).
Sortie : mix.wav (48 kHz, stéréo, 16 bits), durée = durée du film.
"""
import json, math, wave
from pathlib import Path
import numpy as np

HERE = Path(__file__).parent
TL = json.loads((HERE / 'timeline.json').read_text())
SR = 48000
rng = np.random.default_rng(7)

# ── timeline ──
LEAD_IN, PADS = 0.8, {'s0_hook': .5, 's1_problem': .5, 's2_reveal': .4, 's3a_search': .5, 's3b_duty': .4,
                      's3c_request': .5, 's3d_answer': .5, 's4_trust': .5, 's5_cta': 2.8}
t = LEAD_IN; S = {}; DUR = {}
for seg in TL['segments']:
    S[seg['id']] = t; DUR[seg['id']] = seg['dur']; t += seg['dur'] + PADS[seg['id']]
END = t
N = int(math.ceil(END * SR))
print(f"Durée film {END:.2f}s · {N} échantillons")

L = np.zeros(N); R = np.zeros(N)      # musique (stéréo)
SFX = np.zeros(N)                    # effets (mono, non atténués)
VO = np.zeros(N)                     # voix (mono)

def add(buf, sig, at, gain=1.0, pan=0.0):
    """Ajoute un signal mono/stéréo à la position `at` (s). pan ∈ [-1, 1]."""
    i0 = int(at * SR)
    if i0 >= N: return
    n = min(len(sig), N - i0)
    if n <= 0: return
    gl, gr = gain * math.sqrt((1 - pan) / 2) * 1.414, gain * math.sqrt((1 + pan) / 2) * 1.414
    if isinstance(buf, list):  # stéréo [L, R]
        buf[0][i0:i0 + n] += sig[:n] * gl; buf[1][i0:i0 + n] += sig[:n] * gr
    else:
        buf[i0:i0 + n] += sig[:n] * gain

def env_ad(n, a, d, curve=4.0):
    """Attaque linéaire `a` s, décroissance exp `d` s (n échantillons)."""
    e = np.ones(n)
    ia = min(n, int(a * SR)); e[:ia] = np.linspace(0, 1, ia) ** 1.5
    rest = np.arange(n - ia) / SR
    e[ia:] = np.exp(-rest * curve / max(d, 1e-3))
    return e

def sine(f, n, phase=0.0):
    return np.sin(2 * np.pi * f * np.arange(n) / SR + phase)

def sweep(f0, f1, n, curve=1.0):
    """Sinus à glissando (fréquence intégrée)."""
    tt = np.arange(n) / SR
    f = f0 + (f1 - f0) * (tt / (n / SR)) ** curve
    ph = 2 * np.pi * np.cumsum(f) / SR
    return np.sin(ph)

def noise(n):
    return rng.standard_normal(n)

def lp(x, cutoff, order=2):
    """Filtrage passe-bas par FFT (réponse butterworth-ish)."""
    X = np.fft.rfft(x); f = np.fft.rfftfreq(len(x), 1 / SR)
    H = 1 / np.sqrt(1 + (f / cutoff) ** (2 * order))
    return np.fft.irfft(X * H, n=len(x))

def hp(x, cutoff, order=2):
    X = np.fft.rfft(x); f = np.fft.rfftfreq(len(x), 1 / SR)
    H = 1 / np.sqrt(1 + (cutoff / np.maximum(f, 1e-3)) ** (2 * order))
    return np.fft.irfft(X * H, n=len(x))

def note(name):
    """'D3' → fréquence."""
    names = {'C': 0, 'C#': 1, 'D': 2, 'D#': 3, 'E': 4, 'F': 5, 'F#': 6, 'G': 7, 'G#': 8, 'A': 9, 'A#': 10, 'B': 11}
    p, o = name[:-1], int(name[-1])
    return 440 * 2 ** ((names[p] + (o - 4) * 12 - 9) / 12)

def chord_pad(notes, dur, a=0.6, r=0.9, gain=1.0, bright=0.35):
    """Nappe : sommes de sinus harmoniques désaccordés, enveloppe ADSR."""
    n = int(dur * SR); out = np.zeros((2, n))
    for k, nm in enumerate(notes):
        f = note(nm)
        for d, pan in ((-0.004, -0.6), (0.0, 0.0), (0.004, 0.6)):
            sig = sine(f * (1 + d), n, rng.uniform(0, 6.28)) + bright * 0.5 * sine(2 * f * (1 + d), n) + bright * 0.18 * sine(3 * f * (1 + d), n)
            out[0] += sig * (1 - pan) / 2; out[1] += sig * (1 + pan) / 2
    e = np.ones(n); ia = min(n, int(a * SR)); ir = min(n, int(r * SR))
    e[:ia] = np.linspace(0, 1, ia) ** 1.3
    if ir > 0: e[-ir:] *= np.linspace(1, 0, ir) ** 1.2
    return out * e * gain / (len(notes) * 3)

def kick(at, gain=0.3, f0=140, f1=42, dec=0.35, pan=0.0):
    n = int(0.6 * SR)
    sig = sweep(f0, f1, n, 0.6) * np.exp(-np.arange(n) / SR / dec)
    add(SFX if gain > 0.25 else L, sig, at, gain, pan) if False else None
    i0 = int(at * SR); m = min(n, N - i0)
    gl = gain * math.sqrt((1 - pan) / 2) * 1.414; gr = gain * math.sqrt((1 + pan) / 2) * 1.414
    L[i0:i0 + m] += sig[:m] * gl; R[i0:i0 + m] += sig[:m] * gr

def tick(at, gain=0.08, cutoff=4000, length=0.012):
    n = int(length * SR)
    add(SFX, hp(noise(n), cutoff) * np.exp(-np.arange(n) / SR / (length / 3)), at, gain)

def click(at, gain=0.22, f=1500):
    n = int(0.045 * SR)
    sig = (sine(f, n) * 0.6 + hp(noise(n), 3000) * 0.5) * np.exp(-np.arange(n) / SR / 0.012)
    add(SFX, sig, at, gain)

def ding(at, gain=0.2):
    n = int(1.2 * SR); tt = np.arange(n) / SR
    sig = (np.sin(2 * np.pi * 880 * tt) + 0.5 * np.sin(2 * np.pi * 1320 * tt) + 0.25 * np.sin(2 * np.pi * 1760 * tt)) * np.exp(-tt / 0.45)
    add(SFX, sig * np.minimum(1, tt / 0.004), at, gain)

def pop(at, gain=0.14, f=700):
    n = int(0.18 * SR)
    sig = sweep(f, f * 1.6, n, 0.5) * np.exp(-np.arange(n) / SR / 0.07)
    add(SFX, sig * np.minimum(1, np.arange(n) / SR / 0.003), at, gain)

def whoosh(at, dur=0.5, gain=0.16, up=True):
    n = int(dur * SR); tt = np.linspace(0, 1, n)
    x = noise(n)
    lo = lp(x, 600); hi = hp(lp(x, 6000), 1200)
    mix_ = lo * (1 - tt) + hi * tt if up else lo * tt + hi * (1 - tt)
    env = np.sin(np.pi * tt) ** 1.5
    add(SFX, mix_ * env * 0.5, at, gain)

def impact(at, gain=0.6):
    n = int(2.2 * SR)
    boom = sweep(90, 32, n, 0.35) * np.exp(-np.arange(n) / SR / 0.6)
    add(SFX, boom * 0.8, at, gain)
    burst = lp(noise(int(0.5 * SR)), 900) * np.exp(-np.arange(int(0.5 * SR)) / SR / 0.12)
    add(SFX, burst * 0.6, at, gain * 0.7)
    # shimmer
    m = int(2.0 * SR); tt = np.arange(m) / SR
    sh = sum(np.sin(2 * np.pi * f * tt + rng.uniform(0, 6)) for f in (2093, 2637, 3136, 4186, 4699)) / 5
    add(SFX, sh * np.exp(-tt / 0.7) * 0.5, at, gain * 0.35)

def riser(at, dur, gain=0.25):
    n = int(dur * SR); tt = np.linspace(0, 1, n)
    nz = noise(n); lo = lp(nz, 300); hi = lp(nz, 4000)
    sweep_ = lo * (1 - tt) + hi * tt
    tone = sweep(160, 640, n, 1.2) * 0.35
    add(SFX, (sweep_ * 0.5 + tone) * tt ** 2.2, at, gain)

# ═══════════════ MUSIQUE ═══════════════
# 1 · Drone tendu (accroche + problème)
dr_end = S['s2_reveal']
n = int((dr_end + 0.2) * SR); tt = np.arange(n) / SR
drone = (np.sin(2 * np.pi * note('D2') * tt) * 0.6 + np.sin(2 * np.pi * note('A2') * tt + 1) * 0.35
         + np.sin(2 * np.pi * note('D3') * tt + 2) * 0.18 + lp(noise(n), 250) * 0.5)
lfo = 0.65 + 0.35 * np.sin(2 * np.pi * 0.18 * tt)
cresc = np.clip((tt - (S['s1_problem'] + DUR['s1_problem'] - 3.0)) / 3.0, 0, 1) ** 1.6
g = lfo * (0.7 + 0.9 * cresc)
cut = np.clip((dr_end + 0.2 - tt) / 0.25, 0, 1)  # coupure nette à l'impact
L[:n] += drone * g * cut * 0.055; R[:n] += drone * g * cut * 0.055

# battement de cœur (23:47, anxiété)
tb = S['s0_hook'] + 0.6
while tb < dr_end - 0.6:
    kick(tb, 0.11, 70, 38, 0.22); kick(tb + 0.24, 0.07, 65, 36, 0.18)
    tb += 1.2
# tic-tac de l'horloge
for k in range(int((dr_end - S['s0_hook']) * 1.0)):
    tick(S['s0_hook'] + 0.4 + k, 0.04, 3500, 0.01)

# 2 · Impact + nappe
impact(S['s2_reveal'], 0.65)
PROG = [['D3', 'A3', 'F#4', 'E4'], ['A2', 'E3', 'C#4', 'A3'], ['B2', 'F#3', 'D4', 'A3'], ['G2', 'D3', 'B3', 'F#4']]
pad_start = S['s2_reveal'] + 0.05; bar = 2.4  # 4 temps à 100 BPM
seg_gain = {'s2_reveal': 1.0, 's3a_search': 0.8, 's3b_duty': 0.8, 's3c_request': 0.75, 's3d_answer': 0.85, 's4_trust': 0.6, 's5_cta': 1.05}
def section_gain(tsec):
    for k in reversed(list(S)):
        if tsec >= S[k]: return seg_gain.get(k, 0.8)
    return 0.8
ci = 0; tc = pad_start
while tc < END - 1.2:
    ch = PROG[ci % 4]; ci += 1
    dur = bar + 0.5
    pad = chord_pad(ch, dur, 0.7, 0.9, 0.085 * section_gain(tc), 0.3 if tc < S['s4_trust'] else 0.22)
    add([L, R], pad[0], tc, 1.0, -0.4); add([L, R], pad[1], tc, 1.0, 0.4)
    # basse : fondamentale une octave en dessous, tenue
    f0 = note(ch[0]) / 2
    nb = int(bar * SR); tb_ = np.arange(nb) / SR
    bass = np.sin(2 * np.pi * f0 * tb_) * np.minimum(1, tb_ / 0.05) * np.minimum(1, (bar - tb_) / 0.3)
    add([L, R], bass, tc, 0.065 * section_gain(tc), 0)
    tc += bar

# 3 · Pulse produit (kick + hi-hat + arpège) sur les démos
prod0, prod1 = S['s3a_search'], S['s4_trust']
beat = 0.6
tb = prod0
while tb < prod1 - 0.1:
    kick(tb, 0.085, 120, 45, 0.3)
    tick(tb + beat / 2, 0.02, 7000, 0.02)  # hi-hat « off-beat »
    # arpège discret sur les doubles-croches (tons de l'accord courant)
    ch = PROG[int((tb - pad_start) // bar) % 4]
    for j in range(2):
        f = note(ch[(j + int(tb * 2)) % len(ch)]) * 2
        na = int(0.25 * SR); ta = np.arange(na) / SR
        pluck = np.sin(2 * np.pi * f * ta) * np.exp(-ta / 0.08) * 0.02
        add([L, R], pluck, tb + j * beat / 2 + beat / 4, 0.8, (-0.5 if j == 0 else 0.5))
    tb += beat

# 4 · Swell avant le logo final + impact + sparkles
riser(S['s5_cta'] - 1.2, 1.2, 0.16)
impact(S['s5_cta'], 0.55)
for k in range(8):
    pop(S['s5_cta'] + 0.3 + k * 0.18, 0.06, 900 + k * 90)

# ═══════════════ SFX ═══════════════
# transitions
whoosh(S['s3b_duty'], 0.45, 0.1)           # glissement de l'écran
whoosh(S['s3c_request'], 0.5, 0.12, up=False)
whoosh(S['s3d_answer'] + 6.6, 0.6, 0.11)    # dézoom vers le line-up
whoosh(S['s4_trust'], 0.5, 0.12)
riser(S['s2_reveal'] - 2.6, 2.6, 0.15)       # avant l'impact de révélation
# frappes de clavier (recherche + formulaire)
for k in range(15): click(S['s3a_search'] + 2.4 + k * 0.21, 0.07, 2200 + (k % 3) * 200)
for k in range(16): click(S['s3c_request'] + 0.7 + k * 0.068, 0.06, 2100 + (k % 4) * 150)
# clics curseur
click(S['s3a_search'] + 1.6, 0.14); click(S['s3a_search'] + 11.0, 0.15, 1300)
click(S['s3c_request'] + 3.7, 0.16, 1100); ding(S['s3c_request'] + 4.3, 0.13)
click(S['s3d_answer'] + 3.45, 0.15, 1400); click(S['s3d_answer'] + 5.15, 0.14, 1200)
# notifications envoyées aux pharmaciens
for i in range(6): pop(S['s3c_request'] + 5.5 + i * 0.12, 0.09, 650 + i * 70)
# bulles WhatsApp
pop(S['s3d_answer'] + 5.6, 0.14, 900); pop(S['s3d_answer'] + 6.2, 0.12, 1100)
# apparition des réponses
for a in (0.9, 1.3, 1.7): pop(S['s3d_answer'] + a, 0.1, 800)
# épingles de garde
for i in range(5): pop(S['s3b_duty'] + 1.2 + i * 0.18, 0.08, 500 + i * 60)
# dissolution de l'ordonnance (souffle doux)
whoosh(S['s4_trust'] + 4.6, 1.4, 0.1, up=True)

# ═══════════════ VOIX ═══════════════
vo_mask = np.zeros(N)
for seg in TL['segments']:
    with wave.open(str(HERE / 'vo' / seg['file']), 'rb') as w:
        assert w.getframerate() == SR
        data = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float32) / 32768
    if w.getnchannels() == 2: data = data.reshape(-1, 2).mean(axis=1)
    add(VO, data, S[seg['id']], 1.0)
    i0, i1 = int(S[seg['id']] * SR), int((S[seg['id']] + seg['dur']) * SR)
    vo_mask[i0:i1] = 1
    # respiration : léger fondu de entrée/sortie sur chaque segment
    fi = min(len(data), int(0.015 * SR))
    VO[i0:i0 + fi] *= np.linspace(0.3, 1, fi)

# ── ducking de la musique sous la voix ──
def box(x, w):
    """Filtre boîte (moyenne glissante) O(n) via somme cumulée."""
    c = np.cumsum(np.concatenate([[0.0], x]))
    idx = np.arange(len(x))
    lo = np.maximum(0, idx - w // 2); hi = np.minimum(len(x), idx + w // 2 + 1)
    return (c[hi] - c[lo]) / (hi - lo)
# attack lente (on baisse doucement quand la voix démarre), release rapide
duck = box(box(vo_mask, int(0.5 * SR)), int(0.25 * SR))
music_gain = 1.0 - 0.55 * np.clip(duck, 0, 1)
L *= music_gain; R *= music_gain

# ── master ──
vo_gain = 1.0; sfx_gain = 0.6
mL = L + SFX * sfx_gain * 0.5 + VO * vo_gain
mR = R + SFX * sfx_gain * 0.5 + VO * vo_gain
# fondu global
fi = int(0.4 * SR); mL[:fi] *= np.linspace(0, 1, fi); mR[:fi] *= np.linspace(0, 1, fi)
fo = int(1.6 * SR); mL[-fo:] *= np.linspace(1, 0, fo); mR[-fo:] *= np.linspace(1, 0, fo)
# soft clip (tanh doux) + normalisation -1 dBFS
mix = np.stack([mL, mR], axis=1)
mix = np.tanh(mix * 1.3) / np.tanh(1.3)
mix *= 0.89 / np.max(np.abs(mix))
pcm = (mix * 32767).astype(np.int16)
with wave.open(str(HERE / 'mix.wav'), 'wb') as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
print(f"mix.wav écrit · pic {np.max(np.abs(mix)):.2f} · {END:.2f}s")
def rms_db(x):
    r = np.sqrt(np.mean(x ** 2)) + 1e-12
    return 20 * math.log10(r)
print(f"Bus RMS  · VO {rms_db(VO):6.1f} dB · musique (duckée) L{rms_db(L):6.1f} R{rms_db(R):6.1f} dB · SFX {rms_db(SFX):6.1f} dB · mix {rms_db(mix):6.1f} dB")
# musique seule dans un trou de voix (entre s3a et s3b)
g0, g1 = int((S['s3a_search'] + DUR['s3a_search'] - 0.2) * SR), int(S['s3b_duty'] * SR)
print(f"Musique dans le trou de voix  : {rms_db(np.concatenate([L[g0:g1], R[g0:g1]])):.1f} dB")
v0, v1 = int(S['s3a_search'] * SR), int((S['s3a_search'] + DUR['s3a_search']) * SR)
print(f"Voix / musique sous la voix   : {rms_db(VO[v0:v1]):.1f} dB / {rms_db(np.concatenate([L[v0:v1], R[v0:v1]])):.1f} dB  (écart {rms_db(VO[v0:v1]) - rms_db(np.concatenate([L[v0:v1], R[v0:v1]])):.1f} dB)")
# stats par section
for k, v in S.items(): print(f"  {k:12s} @ {v:6.2f}s  vo {DUR[k]:.2f}s")
