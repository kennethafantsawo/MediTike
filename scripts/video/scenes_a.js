/* MediTike film — scènes A : accroche, problème, révélation. */
'use strict';

/* ───────────────────────── S0 · ACCROCHE ─────────────────────────
   « Lomé, vingt-trois heures quarante-sept. Votre enfant a de la fièvre. » */
function sceneHook(ctx, t, s) {
  const d = s.voDur, lt = t - s.start, c = f => f * d;
  const cam = kf([
    { t: s.start, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + d, s: 1.05, fx: 960, fy: 540, cx: 940, cy: 540 },
  ], t);
  ctx.save(); applyCam(ctx, cam);

  // ── Téléphone dans le noir (le parent le saisit) ──
  const pPhone = easeOutCubic(prog(lt, c(0.58), c(0.95)));
  if (pPhone > 0) {
    const py = lerp(1340, 760, pPhone);
    phone(ctx, 1560, py, 1.0, (sc) => {
      uiSearchScreen(sc, 0, '', false, false, 1);
      sc.fillStyle = 'rgba(4,17,11,0.62)'; sc.fillRect(0, 0, SCREEN_W, SCREEN_H); // nuit
    }, { rot: -0.12, glow: 0.45 * pPhone, shadow: 0.6 });
  }

  // ── Kicker ──
  const kp = prog(lt, 0.25, 0.9);
  ctx.save();
  ctx.globalAlpha = clamp(kp * 1.5);
  ctx.beginPath(); ctx.arc(176, 144, 7, 0, Math.PI * 2);
  ctx.fillStyle = PAL.danger; ctx.globalAlpha *= 0.5 + 0.5 * Math.abs(Math.sin(lt * 4));
  ctx.fill(); ctx.restore();
  letters(ctx, 'LOMÉ · TOGO', 196, 152, 22, { p: kp, weight: 600, family: UI, color: PAL.dim, stagger: 0.04, tracking: 4 });

  // ── Horloge 23:47 ──
  const shrink = easeInOutCubic(prog(lt, c(0.52), c(0.64)));
  const size = lerp(300, 44, shrink);
  const cx0 = lerp(150, 150, shrink), cy0 = lerp(520, 232, shrink);
  ctx.save();
  ctx.font = font(700, size, DISPLAY); ctx.textBaseline = 'alphabetic';
  const p23 = prog(lt, 0.35, 0.9), p47 = prog(lt, 1.05, 1.6);
  // « 23 »
  ctx.globalAlpha = easeOutCubic(p23);
  ctx.fillStyle = PAL.ink;
  ctx.fillText('23', cx0, cy0);
  // « : » clignote
  const blink = (Math.floor(lt * 2) % 2 === 0) ? 1 : 0.25;
  ctx.globalAlpha = easeOutCubic(p23) * blink * (shrink < 0.5 ? 1 : 0.8);
  ctx.fillText(':', cx0 + measure(ctx, '23') + 6, cy0 - size * 0.06);
  // « 47 » arrive par le bas (roulement)
  const e47 = easeOutBack(p47, 1.4);
  ctx.save();
  ctx.beginPath(); ctx.rect(cx0 + measure(ctx, '23:') + 10, cy0 - size * 1.1, size * 1.5, size * 1.5); ctx.clip();
  ctx.globalAlpha = clamp(p47 * 2);
  ctx.fillStyle = PAL.gold;
  ctx.fillText('47', cx0 + measure(ctx, '23:') + 12, cy0 + (1 - e47) * size * 0.9);
  ctx.restore();
  ctx.restore();

  // ── Phrase ──
  const pA = prog(lt, c(0.55), c(0.7));
  const pB = prog(lt, c(0.6), c(0.76));
  if (pA > 0) {
    kinetic(ctx, 'Votre enfant', 150, 560, 118, { p: pA, color: PAL.ink, stagger: 0.3, rise: 0.9 });
    kinetic(ctx, 'a de la fièvre.', 150, 700, 118, { p: pB, color: PAL.ink, accent: 'fièvre.', accentColor: '#F08E78', stagger: 0.3, rise: 0.9 });
  }
  // halo chaleureux sous « fièvre »
  if (pB > 0.5) {
    const heat = (pB - 0.5) * 2;
    ctx.save(); ctx.globalCompositeOperation = 'lighter';
    const g = ctx.createRadialGradient(560, 660, 10, 560, 660, 420);
    g.addColorStop(0, `rgba(240,142,120,${0.08 * heat * (0.7 + 0.3 * Math.sin(lt * 5))})`);
    g.addColorStop(1, 'rgba(240,142,120,0)');
    ctx.fillStyle = g; ctx.fillRect(0, 300, 1200, 700); ctx.restore();
  }
  ctx.restore();

  // fondu depuis noir
  flash(ctx, 1 - easeOutCubic(prog(lt, 0, 0.9)), '0,0,0');
}

/* ───────────────────────── S1 · PROBLÈME ─────────────────────────
   « La pharmacie du quartier est fermée. Où trouver le médicament, à cette heure-ci ? » */
const MAP = { ox: 880, oy: 150, w: 980, h: 810 };
const STREETS = [
  [[0, 330], [320, 325], [600, 355], [980, 345]],
  [[0, 570], [430, 555], [980, 620]],
  [[220, 0], [230, 330], [205, 810]],
  [[575, 0], [592, 330], [620, 810]],
  [[0, 130], [460, 365], [980, 150]],
  [[825, 0], [815, 330], [860, 620]],
];
const COAST = [[0, 710], [330, 760], [650, 775], [980, 725]];
const DISTRICTS = [['ADAWLATO', 320, 250], ['NYÉKONAKPOE', 110, 480], ['TOKOIN', 700, 460], ['AMOUTIVÉ', 600, 660], ['BÈ', 890, 670]];
const PINS = [[365, 330], [225, 515], [610, 352], [760, 570], [460, 620], [165, 210]];

function mapPath(ctx, pts, p) {
  // trace la polyline progressivement (longueur cumulée)
  const segs = [];
  let total = 0;
  for (let i = 0; i < pts.length - 1; i++) {
    const l = Math.hypot(pts[i + 1][0] - pts[i][0], pts[i + 1][1] - pts[i][1]);
    segs.push(l); total += l;
  }
  let remain = total * clamp(p);
  ctx.beginPath();
  ctx.moveTo(MAP.ox + pts[0][0], MAP.oy + pts[0][1]);
  for (let i = 0; i < segs.length && remain > 0; i++) {
    const f = Math.min(1, remain / segs[i]);
    ctx.lineTo(MAP.ox + lerp(pts[i][0], pts[i + 1][0], f), MAP.oy + lerp(pts[i][1], pts[i + 1][1], f));
    remain -= segs[i];
  }
  ctx.stroke();
}

function drawMap(ctx, lt, alpha, closedProg) {
  ctx.save();
  ctx.globalAlpha = alpha;
  // mer (côte sud de Lomé)
  const sea = prog(lt, 0.2, 1.4);
  if (sea > 0) {
    ctx.beginPath();
    ctx.moveTo(MAP.ox, MAP.oy + COAST[0][1]);
    for (let i = 1; i < COAST.length; i++) ctx.lineTo(MAP.ox + COAST[i][0], MAP.oy + COAST[i][1]);
    ctx.lineTo(MAP.ox + MAP.w, MAP.oy + MAP.h); ctx.lineTo(MAP.ox, MAP.oy + MAP.h); ctx.closePath();
    ctx.fillStyle = 'rgba(30,90,110,0.18)'; ctx.globalAlpha = alpha * sea * 0.9; ctx.fill();
    ctx.globalAlpha = alpha;
  }
  // rues
  ctx.lineCap = 'round'; ctx.lineJoin = 'round';
  STREETS.forEach((st, i) => {
    ctx.strokeStyle = i < 2 ? 'rgba(255,255,255,0.17)' : 'rgba(255,255,255,0.11)';
    ctx.lineWidth = i < 2 ? 6 : 3.5;
    mapPath(ctx, st, easeInOutCubic(prog(lt, 0.15 + i * 0.08, 1.2 + i * 0.08)));
  });
  // côte
  ctx.strokeStyle = 'rgba(120,190,200,0.35)'; ctx.lineWidth = 3;
  mapPath(ctx, COAST, sea);
  // quartiers
  ctx.font = font(600, 18, UI); ctx.fillStyle = 'rgba(255,255,255,0.32)'; ctx.textBaseline = 'middle';
  DISTRICTS.forEach(([n, x, y], i) => {
    ctx.globalAlpha = alpha * prog(lt, 0.9 + i * 0.08, 1.5 + i * 0.08);
    ctx.fillText(n, MAP.ox + x - measure(ctx, n) / 2, MAP.oy + y);
  });
  ctx.globalAlpha = alpha;

  // pharmacies
  PINS.forEach(([x, y], i) => {
    const drop = easeOutBack(prog(lt, 0.5 + i * 0.11, 0.95 + i * 0.11), 1.6);
    if (drop <= 0) return;
    const px = MAP.ox + x, py = MAP.oy + y + (1 - drop) * -60;
    const closed = easeInOutCubic(prog(lt, 0.95 + i * 0.1, 1.35 + i * 0.1));
    // ombre
    ctx.fillStyle = 'rgba(0,0,0,0.35)';
    ctx.beginPath(); ctx.ellipse(px, MAP.oy + y + 28, 20, 6, 0, 0, Math.PI * 2); ctx.fill();
    // tige
    ctx.fillStyle = closed > 0.5 ? '#5A6B63' : PAL.emDeep;
    ctx.fillRect(px - 7, py - 4, 14, 38);
    // tête
    ctx.beginPath(); ctx.arc(px, py, 28, 0, Math.PI * 2);
    ctx.fillStyle = closed > 0.5 ? '#6B7A72' : PAL.em; ctx.fill();
    ctx.strokeStyle = 'rgba(255,255,255,0.9)'; ctx.lineWidth = 2.5; ctx.stroke();
    // croix
    ctx.fillStyle = closed > 0.5 ? '#2B332F' : '#0E2A1E';
    ctx.fillRect(px - 3, py - 12, 6, 24); ctx.fillRect(px - 12, py - 3, 24, 6);
    // « FERMÉ »
    if (closed > 0) {
      ctx.save();
      ctx.translate(px, py - 54); ctx.scale(easeOutBack(closed, 1.5), easeOutBack(closed, 1.5));
      const pulse = 0.75 + 0.25 * Math.sin(lt * 6);
      ctx.globalAlpha = alpha * closed;
      rr(ctx, -54, -19, 108, 38, 19);
      ctx.fillStyle = 'rgba(228,103,91,0.18)'; ctx.fill();
      ctx.strokeStyle = `rgba(228,103,91,${pulse})`; ctx.lineWidth = 2; ctx.stroke();
      ctx.fillStyle = '#F5907F'; ctx.font = font(800, 17, UI); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
      ctx.fillText('FERMÉ', 0, 1);
      ctx.restore();
    }
  });
  ctx.restore();
}

function sceneProblem(ctx, t, s) {
  const d = s.voDur, lt = t - s.start, c = f => f * d;
  // tremblement discret en fin de scène
  const shake = prog(lt, c(0.82), d) * 1.2;
  const cam = kf([
    { t: s.start, s: 1.04, fx: 900, fy: 560, cx: 960, cy: 540 },
    { t: s.start + d, s: 1.1, fx: 960, fy: 540, cx: 960, cy: 540 },
  ], t);
  ctx.save();
  applyCam(ctx, cam);
  if (shake > 0) ctx.translate(Math.sin(lt * 60) * shake, Math.cos(lt * 47) * shake * 0.6);

  // le téléphone de l'accroche s'évacue vers le bas
  const pOut = prog(lt, 0, 0.7);
  if (pOut < 1) {
    phone(ctx, 1560, 760 + easeInCubic(pOut) * 700, 1.0, (sc) => {
      uiSearchScreen(sc, 0, '', false, false, 1);
      sc.fillStyle = 'rgba(4,17,11,0.42)'; sc.fillRect(0, 0, SCREEN_W, SCREEN_H);
    }, { rot: -0.12, alpha: 1 - pOut, glow: 0.3 * (1 - pOut), shadow: 0.4 });
  }

  const mapAlpha = 1 - easeInOutCubic(prog(lt, c(0.88), c(0.98)));
  drawMap(ctx, lt, mapAlpha * easeOutCubic(prog(lt, 0.1, 0.8)), 0);

  // horloge en haut à droite
  ctx.save();
  pill(ctx, '23:47', MAP.ox + MAP.w - 110, 118, { size: 18, h: 34, weight: 700, color: PAL.ink, bg: 'rgba(0,0,0,0.35)', border: 'rgba(255,255,255,0.15)', alpha: easeOutCubic(prog(lt, 0.3, 0.8)) * mapAlpha });
  ctx.restore();

  // Texte
  const pA = prog(lt, c(0.44), c(0.58));
  const pB = prog(lt, c(0.5), c(0.66));
  const pC = prog(lt, c(0.74), c(0.86));
  ctx.save();
  ctx.globalAlpha = mapAlpha;
  kinetic(ctx, 'Où trouver un', 150, 470, 108, { p: pA, color: PAL.ink, stagger: 0.3 });
  kinetic(ctx, 'médicament ?', 150, 590, 108, { p: pB, color: PAL.ink, accent: 'médicament', accentColor: PAL.gold, stagger: 0.25 });
  if (pC > 0) kinetic(ctx, 'à cette heure-ci ?', 154, 660, 34, { p: pC, color: PAL.dim, weight: 500, family: UI, stagger: 0.3, rise: 0.6 });
  ctx.restore();

  // gros « ? » central → match cut vers le logo
  const pQ = prog(lt, c(0.9), c(1.0));
  if (pQ > 0) {
    ctx.save();
    ctx.globalAlpha = easeOutCubic(pQ);
    ctx.translate(1320, 520); ctx.scale(lerp(0.6, 1.1, easeOutBack(pQ)), lerp(0.6, 1.1, easeOutBack(pQ)));
    ctx.fillStyle = PAL.gold; ctx.font = font(700, 320, DISPLAY); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
    ctx.fillText('?', 0, 10);
    ctx.restore();
  }
  ctx.restore();
}

/* ───────────────────────── S2 · RÉVÉLATION ─────────────────────────
   « Méditik. La santé, au bon endroit. » */
function sceneReveal(ctx, t, s) {
  const d = s.voDur, lt = t - s.start, c = f => f * d;
  const cam = kf([
    { t: s.start, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + d, s: 1.06, fx: 960, fy: 540, cx: 960, cy: 540 },
  ], t);
  ctx.save(); applyCam(ctx, cam);

  // impact
  flash(ctx, 0.9 * (1 - easeOutCubic(prog(lt, 0, 0.45))));
  streaks(ctx, 960, 400, prog(lt, 0, 1.3), 18);
  const pop = easeOutBack(prog(lt, 0.05, 0.75), 1.3);
  // halo
  ctx.save(); ctx.globalCompositeOperation = 'lighter';
  const g = ctx.createRadialGradient(960, 400, 20, 960, 400, 520);
  g.addColorStop(0, `rgba(46,209,134,${0.35 * (0.4 + 0.6 * Math.exp(-lt * 1.5)) * pop})`);
  g.addColorStop(1, 'rgba(46,209,134,0)');
  ctx.fillStyle = g; ctx.fillRect(300, -200, 1320, 1240); ctx.restore();

  // logo
  const ls = 240 * lerp(0.35, 1, pop);
  logoMark(ctx, 960 - ls / 2, 400 - ls / 2 - 60, ls, 1, 0.5 + 0.5 * Math.exp(-lt));

  // wordmark
  const grad = ctx.createLinearGradient(0, 560, 0, 720);
  grad.addColorStop(0, '#F7F1E2'); grad.addColorStop(0.55, PAL.gold); grad.addColorStop(1, PAL.goldDeep);
  const pw = prog(lt, 0.45, 1.35);
  letters(ctx, 'MediTike', 960, 700, 150, { p: pw, color: grad, align: 'center', stagger: 0.07, rise: 0.8 });
  // balayage de lumière sur le wordmark
  const sweep = prog(lt, 1.3, 2.2);
  if (sweep > 0 && sweep < 1) {
    ctx.save();
    ctx.font = font(700, 150, DISPLAY); ctx.textBaseline = 'alphabetic';
    const wdt = measure(ctx, 'MediTike');
    ctx.beginPath(); ctx.rect(960 - wdt / 2, 560, wdt, 160); ctx.clip();
    const sx = lerp(960 - wdt / 2 - 200, 960 + wdt / 2 + 200, sweep);
    const sg = ctx.createLinearGradient(sx - 160, 0, sx + 160, 0);
    sg.addColorStop(0, 'rgba(255,255,255,0)'); sg.addColorStop(0.5, 'rgba(255,255,255,0.55)'); sg.addColorStop(1, 'rgba(255,255,255,0)');
    ctx.globalCompositeOperation = 'source-atop';
    ctx.fillStyle = sg; ctx.fillRect(960 - wdt / 2, 560, wdt, 160);
    ctx.restore();
  }
  // tagline
  const pt = prog(lt, 1.1, 1.8);
  ctx.save();
  kicker(ctx, 'SANTÉ AU TOGO', 960, 760, { size: 22, color: PAL.dim, align: 'center', weight: 500, tracking: 6, alpha: easeOutCubic(pt) });
  ctx.restore();

  // phrase
  const pS = prog(lt, c(0.42), c(0.7));
  if (pS > 0) kinetic(ctx, 'La santé, au bon endroit.', 960, 850, 52, { p: pS, color: PAL.ink, weight: 500, family: UI, align: 'center', stagger: 0.1, rise: 0.5 });

  // particules montantes
  const rnd = mulberry32(11);
  ctx.save(); ctx.globalCompositeOperation = 'lighter';
  for (let i = 0; i < 16; i++) {
    const x0 = rnd() * W, sp = 40 + rnd() * 60, r = 2 + rnd() * 3, ph = rnd() * 6.28;
    const y = H + 40 - ((lt * sp + rnd() * H) % (H + 80));
    ctx.globalAlpha = 0.25 * (0.5 + 0.5 * Math.sin(lt * 2 + ph)) * pop;
    ctx.fillStyle = i % 3 === 0 ? PAL.gold : PAL.em;
    ctx.beginPath(); ctx.arc(x0 + Math.sin(lt + ph) * 20, y, r, 0, Math.PI * 2); ctx.fill();
  }
  ctx.restore();

  // sortie : le logo glisse vers le coin (présence de marque) pendant le fondu
  const out = prog(lt, d - 0.3, d);
  if (out > 0) flash(ctx, out * 0.5, '4,17,11');
  ctx.restore();
}
