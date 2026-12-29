/* MediTike film — timeline, ambiances et rendu d'une frame. */
'use strict';

const SCENE_FN = {
  s0_hook: sceneHook, s1_problem: sceneProblem, s2_reveal: sceneReveal,
  s3a_search: sceneSearch, s3b_duty: sceneDuty, s3c_request: sceneRequest, s3d_answer: sceneAnswers,
  s4_trust: sceneTrust, s5_cta: sceneCta,
};
const PADS = { s0_hook: 0.5, s1_problem: 0.5, s2_reveal: 0.4, s3a_search: 0.5, s3b_duty: 0.4, s3c_request: 0.5, s3d_answer: 0.5, s4_trust: 0.5, s5_cta: 2.8 };
const LEAD_IN = 0.8;

let FILM = null;

function buildTimeline(segments) {
  let t = LEAD_IN;
  const scenes = segments.map(seg => {
    const start = t;
    const dur = seg.dur + (PADS[seg.id] ?? 0.5);
    t = start + dur;
    return { id: seg.id, start, dur, voDur: seg.dur, file: seg.file };
  });
  return { fps: 30, scenes, duration: t, frames: Math.ceil(t * 30) };
}

/* ── ambiances ── */
const AUR_EM = { x: 0.3, y: 0.75, r: 0.7, c: 'rgba(31,163,108,0.55)', a: 1, sp: 0.21, ph: 0, rx: 0.08, ry: 0.06 };
const AUR_EM2 = { x: 0.75, y: 0.3, r: 0.55, c: 'rgba(46,209,134,0.35)', a: 1, sp: 0.17, ph: 2, rx: 0.06, ry: 0.08 };
const AUR_GOLD = { x: 0.2, y: 0.2, r: 0.5, c: 'rgba(217,185,115,0.35)', a: 1, sp: 0.13, ph: 4, rx: 0.05, ry: 0.05 };
const AUR_TEAL = { x: 0.7, y: 0.8, r: 0.6, c: 'rgba(40,120,130,0.35)', a: 1, sp: 0.19, ph: 1, rx: 0.07, ry: 0.05 };
const AUR_RED = { x: 0.8, y: 0.5, r: 0.5, c: 'rgba(200,70,60,0.22)', a: 1, sp: 0.3, ph: 3, rx: 0.04, ry: 0.04 };

const MOODS = {
  s0_hook:    { top: '#020906', bottom: '#061811', aurora: [AUR_EM, AUR_TEAL], auroraAlpha: 0.55, vignette: 0.7 },
  s1_problem: { top: '#050A08', bottom: '#0A1C16', aurora: [AUR_TEAL, AUR_RED], auroraAlpha: 0.6, vignette: 0.68 },
  s2_reveal:  { top: '#05170F', bottom: '#0C3B28', aurora: [AUR_EM, AUR_GOLD, AUR_EM2], auroraAlpha: 1.0, vignette: 0.5 },
  s3a_search: { top: '#04120C', bottom: '#0A2A1D', aurora: [AUR_EM, AUR_GOLD], auroraAlpha: 0.7, vignette: 0.58 },
  s3b_duty:   { top: '#04120C', bottom: '#0A2A1D', aurora: [AUR_EM, AUR_TEAL], auroraAlpha: 0.7, vignette: 0.58 },
  s3c_request:{ top: '#04120C', bottom: '#0A2A1D', aurora: [AUR_EM2, AUR_GOLD], auroraAlpha: 0.7, vignette: 0.58 },
  s3d_answer: { top: '#04120C', bottom: '#0A2A1D', aurora: [AUR_EM, AUR_GOLD], auroraAlpha: 0.75, vignette: 0.55 },
  s4_trust:   { top: '#040E0A', bottom: '#081F17', aurora: [AUR_TEAL, AUR_EM], auroraAlpha: 0.6, vignette: 0.7 },
  s5_cta:     { top: '#05170F', bottom: '#0C3B28', aurora: [AUR_EM, AUR_GOLD, AUR_EM2], auroraAlpha: 1.0, vignette: 0.5 },
};

function lerpHex(a, b, p) {
  const pa = [1, 3, 5].map(i => parseInt(a.slice(i, i + 2), 16));
  const pb = [1, 3, 5].map(i => parseInt(b.slice(i, i + 2), 16));
  return '#' + pa.map((v, i) => Math.round(lerp(v, pb[i], p)).toString(16).padStart(2, '0')).join('');
}

function sceneAt(t) {
  const sc = FILM.scenes;
  let i = 0;
  for (let k = 0; k < sc.length; k++) if (t >= sc[k].start) i = k;
  return i;
}

function render(t, frame) {
  const canvas = document.getElementById('film');
  const ctx = canvas.getContext('2d');
  ctx.setTransform(1, 0, 0, 1, 0, 0);
  ctx.clearRect(0, 0, W, H);
  const i = sceneAt(t), s = FILM.scenes[i], next = FILM.scenes[i + 1];
  const mA = MOODS[s.id], mB = next ? MOODS[next.id] : mA;
  const p = next ? prog(t, next.start, next.start + 0.6) : 0;
  // fond : ambiance courante, puis fondu vers la suivante
  const beat = (t >= 18.6 && t < 57.4) ? 1 + 0.07 * Math.sin(2 * Math.PI * t / 0.6) : 1; // respiration sur le tempo (100 BPM)
  background(ctx, t, p > 0 ? { ...mA, top: lerpHex(mA.top, mB.top, p), bottom: lerpHex(mA.bottom, mB.bottom, p), auroraAlpha: lerp(mA.auroraAlpha, mB.auroraAlpha, p) * beat, vignette: lerp(mA.vignette, mB.vignette, p), aurora: p < 0.5 ? mA.aurora : mB.aurora } : { ...mA, auroraAlpha: mA.auroraAlpha * beat });
  (SCENE_FN[s.id])(ctx, t, s);
  grain(ctx, frame);
  return true;
}

window.init = function (timeline) {
  FILM = buildTimeline(timeline.segments);
  window.FILM = FILM;
  return FILM;
};
window.renderAt = function (t) { return render(t, Math.round(t * FILM.fps)); };
window.renderFrame = function (f) { return render(f / FILM.fps, f); };
window.framePNG = function (f) { render(f / FILM.fps, f); return document.getElementById('film').toDataURL('image/png'); };

(async function boot() {
  const c = document.getElementById('film');
  c.width = W; c.height = H;
  await loadAssets();
  await Promise.all([
    document.fonts.load('700 100px "Space Grotesk"'), document.fonts.load('500 100px "Space Grotesk"'), document.fonts.load('400 100px "Space Grotesk"'),
    document.fonts.load('400 20px "Inter"'), document.fonts.load('500 20px "Inter"'), document.fonts.load('600 20px "Inter"'), document.fonts.load('700 20px "Inter"'), document.fonts.load('800 20px "Inter"'),
  ]);
  await document.fonts.ready;
  window.FONTS_OK = true;
})();
