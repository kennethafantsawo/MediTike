/* MediTike film — scènes B : produit + mini-démos, confiance, appel à l'action. */
'use strict';

const PHONE_X = 1180, PHONE_Y = 600;   // position monde du téléphone héros (scale 1)
// Coordonnées monde d'un point de l'écran logique du téléphone
const fmtFCFA = v => String(v).replace(/\B(?=(\d{3})+(?!\d))/g, ' ');
const pw = (lx, ly, sc = 1, cx = PHONE_X, cy = PHONE_Y) => ({ x: cx - 180 * sc + lx * sc, y: cy - 390 * sc + ly * sc });

/* ───────── écrans du téléphone (repère 360×780) ───────── */
function screenBase(ctx, tab, title, opts = {}) {
  const { badge = null, badgeDot = true } = opts;
  ctx.fillStyle = PAL.uiBg; ctx.fillRect(0, 0, SCREEN_W, SCREEN_H);
  uiStatus(ctx, '23:47');
  uiHeader(ctx, title, { badge });
  uiTabs(ctx, tab);
}

// Écran d'accueil « recherche » (état calme) — sert aussi pour le téléphone dans le noir.
function uiSearchScreen(ctx, _lt, typed, focused, caret) {
  screenBase(ctx, 0, 'Trouvez votre médicament');
  uiSearchBar(ctx, 20, 150, 320, 52, typed, caret, focused);
  if (!typed) {
    ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 13, UI); ctx.textBaseline = 'middle';
    ctx.fillText('Recherches fréquentes', 22, 240);
    ['Paracétamol', 'Amoxicilline', 'Vitamines', 'Anti-paludéen'].forEach((c, i) => {
      const x = 20 + (i % 2) * 162, y = 262 + Math.floor(i / 2) * 42;
      rr(ctx, x, y, 150, 34, 17); ctx.fillStyle = '#FFFFFF'; ctx.fill(); ctx.strokeStyle = PAL.uiLine; ctx.lineWidth = 1; ctx.stroke();
      ctx.fillStyle = PAL.uiInk; ctx.font = font(500, 13, UI); ctx.textBaseline = 'middle';
      ctx.fillText(c, x + 14, y + 18);
    });
  }
}

function cursorPath(ctx, a, c, b, p) { return bezierPoint(a, c, b, easeInOutCubic(p)); }

/* ───────────────────────── S3a · RECHERCHE ───────────────────────── */
const RESULTS = [
  ['Pharmacie du Soleil', 'Adawlato', 1200],
  ['Santé', 'Nyékopé', 1200],
  ['Pharmacie Centrale', 'Tokoin', 1250],
];

function drawSearchScreen(ctx, lt) {
  const full = 'Paracétamol 500';
  const typed = full.slice(0, Math.floor(prog(lt, 2.4, 5.6) * full.length));
  const typing = lt > 2.3 && typed.length < full.length;
  const caret = Math.floor(lt * 3) % 2 === 0;
  screenBase(ctx, 0, null);
  uiSearchBar(ctx, 20, 120, 320, 52, typed, caret, lt > 1.5, 1);
  if (!typed && lt < 2.4) {
    ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 22, DISPLAY); ctx.textBaseline = 'middle';
    ctx.fillText('Trouvez votre médicament', 20, 205);
    ['Paracétamol', 'Amoxicilline', 'Vitamines'].forEach((c, i) => {
      const a = prog(lt, 0.1 + i * 0.1, 0.5 + i * 0.1);
      ctx.save(); ctx.globalAlpha = a;
      rr(ctx, 20, 235 + i * 42, 160, 34, 17); ctx.fillStyle = '#FFFFFF'; ctx.fill(); ctx.strokeStyle = PAL.uiLine; ctx.lineWidth = 1; ctx.stroke();
      ctx.fillStyle = PAL.uiInk; ctx.font = font(500, 13, UI); ctx.textBaseline = 'middle'; ctx.fillText(c, 34, 253 + i * 42);
      ctx.restore();
    });
  }
  // résultats
  const resP = prog(lt, 6.6, 7.2);
  if (resP > 0) {
    ctx.save(); ctx.globalAlpha = resP;
    ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 15, UI); ctx.textBaseline = 'middle';
    ctx.fillText(`${Math.round(3 * easeOutCubic(prog(lt, 6.6, 7.3)))} officines ont ce médicament`, 20, 192);
    ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.arc(322, 188, 4, 0, Math.PI * 2); ctx.fill();
    ctx.restore();
    RESULTS.forEach((r, i) => {
      const p = prog(lt, 7.3 + i * 0.22, 7.8 + i * 0.22);
      const selected = lt > 11.0 && i === 0;
      uiCard(ctx, 20, 215 + i * 118, 320, 106, p, () => {
        if (selected) { ctx.fillStyle = 'rgba(31,163,108,0.08)'; ctx.fillRect(0, 215 + i * 118, 320, 106); }
        ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 15, UI); ctx.textBaseline = 'middle';
        ctx.fillText(r[0], 14, 215 + i * 118 + 22);
        ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 12, UI); ctx.fillText(r[1], 14, 215 + i * 118 + 42);
        // prix (compteur)
        const price = Math.round(r[2] * easeOutCubic(prog(lt, 7.6 + i * 0.22, 8.6 + i * 0.22)));
        ctx.fillStyle = selected ? PAL.emDeep : PAL.uiInk; ctx.font = font(700, selected ? 19 : 17, UI);
        ctx.fillText(`${fmtFCFA(price)} FCFA`, 14, 215 + i * 118 + 78);
        if (selected) { ctx.fillStyle = PAL.gold; rr(ctx, 14, 215 + i * 118 + 90, measure(ctx, `${fmtFCFA(price)} FCFA`), 3, 1.5); ctx.fill(); }
        rr(ctx, 230, 215 + i * 118 + 60, 76, 24, 12); ctx.fillStyle = 'rgba(31,163,108,0.12)'; ctx.fill();
        ctx.fillStyle = PAL.emDeep; ctx.font = font(700, 11, UI); ctx.textAlign = 'center'; ctx.fillText('EN STOCK', 268, 215 + i * 118 + 72); ctx.textAlign = 'left';
        // petites barres de stock
        for (let k = 0; k < 4; k++) { ctx.fillStyle = k < 3 ? PAL.em : PAL.uiLine; rr(ctx, 230 + k * 14, 215 + i * 118 + 22, 10, 10, 3); ctx.fill(); }
      });
      if (selected) {
        const g = easeOutCubic(prog(lt, 11.0, 11.4));
        rr(ctx, 20, 215 + i * 118, 320, 106, 16);
        ctx.strokeStyle = `rgba(31,163,108,${g})`; ctx.lineWidth = 2.5; ctx.stroke();
        ctx.save(); ctx.globalCompositeOperation = 'lighter';
        ctx.shadowColor = 'rgba(46,209,134,0.5)'; ctx.shadowBlur = 24 * g; ctx.strokeStyle = 'rgba(46,209,134,0.01)'; ctx.lineWidth = 1; ctx.stroke(); ctx.restore();
      }
    });
    // note bas de liste
    ctx.save(); ctx.globalAlpha = prog(lt, 8.6, 9.2) * 0.9;
    ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 11, UI); ctx.textBaseline = 'middle';
    ctx.fillText('Prix mis à jour à l’instant · stocks des officines partenaires', 20, 215 + 3 * 118 + 10);
    ctx.restore();
  }
}

function sceneSearch(ctx, t, s) {
  const d = s.voDur, lt = t - s.start, c = f => f * d;
  const cam = kf([
    { t: s.start, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + 2.1, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + 3.1, s: 1.55, fx: 1180, fy: 430, cx: 560, cy: 440 },
    { t: s.start + 6.9, s: 1.55, fx: 1180, fy: 430, cx: 560, cy: 440 },
    { t: s.start + 7.9, s: 1.55, fx: 1180, fy: 610, cx: 560, cy: 560 },
    { t: s.start + 12.3, s: 1.55, fx: 1180, fy: 610, cx: 560, cy: 560 },
    { t: s.start + d + 0.5, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
  ], t);
  ctx.save(); applyCam(ctx, cam);

  phone(ctx, PHONE_X, PHONE_Y, 1.0, (sc) => drawSearchScreen(sc, lt), { glow: 0.35 });

  // curseur : saisit la barre, puis clique la 1ʳᵉ carte
  const c1 = cursorPath(ctx, pw(300, 640), pw(260, 330), pw(120, 146), prog(lt, 0.9, 1.5));
  const c2 = cursorPath(ctx, pw(120, 146), pw(320, 420), pw(120, 262), prog(lt, 10.2, 10.9));
  const show1 = lt > 0.8 && lt < 1.9, show2 = lt > 10.1 && lt < 12.4;
  if (show1) cursor(ctx, c1.x, c1.y, prog(lt, 1.55, 1.85), lt > 1.5 && lt < 1.65 ? 1 : 0);
  if (show2) cursor(ctx, c2.x, c2.y, prog(lt, 11.0, 11.35), lt > 10.95 && lt < 11.1 ? 1 : 0);
  ctx.restore();

  // ── Légendes (espace écran) ──
  const fadeOut = (p, a, b) => 1 - prog(lt, a, b);
  const cA = prog(lt, 0.25, 0.85) * fadeOut(0, 2.1, 2.5);
  if (cA > 0) {
    kicker(ctx, '01 — RECHERCHE', 150, 380, { alpha: cA, color: PAL.em });
    kinetic(ctx, 'Recherchez', 150, 480, 92, { p: prog(lt, 0.3, 1.0), alpha: cA, stagger: 0.2 });
    kinetic(ctx, 'votre médicament.', 150, 580, 92, { p: prog(lt, 0.7, 1.5), alpha: cA, accent: 'médicament.', stagger: 0.2 });
  }
  const cB = prog(lt, 2.7, 3.2) * fadeOut(0, 5.6, 6.0);
  if (cB > 0) {
    kicker(ctx, 'NOM · PRINCIPE ACTIF · MARQUE', 1010, 330, { alpha: cB, color: PAL.dim, size: 16, tracking: 3 });
    kinetic(ctx, 'Par nom, principe actif', 1010, 410, 50, { p: prog(lt, 2.7, 3.5), alpha: cB, stagger: 0.1 });
    kinetic(ctx, 'ou marque.', 1010, 475, 50, { p: prog(lt, 3.1, 3.8), alpha: cB, stagger: 0.1, color: PAL.dim });
  }
  const cC = prog(lt, 6.1, 6.6) * fadeOut(0, 8.1, 8.5);
  if (cC > 0) {
    kicker(ctx, 'EN DIRECT', 1010, 330, { alpha: cC, color: PAL.em, size: 16, tracking: 3 });
    kinetic(ctx, 'Scan en direct des', 1010, 410, 50, { p: prog(lt, 6.1, 6.9), alpha: cC, stagger: 0.1 });
    kinetic(ctx, 'officines partenaires.', 1010, 475, 50, { p: prog(lt, 6.5, 7.4), alpha: cC, stagger: 0.1, color: PAL.dim });
  }
  const cD = prog(lt, 8.5, 9.0) * fadeOut(0, 12.6, 13.2);
  if (cD > 0) {
    kicker(ctx, 'DISPONIBILITÉ', 1010, 330, { alpha: cD, color: PAL.em, size: 16, tracking: 3 });
    kinetic(ctx, 'Où il est disponible.', 1010, 410, 50, { p: prog(lt, 8.5, 9.4), alpha: cD, stagger: 0.1 });
    kinetic(ctx, 'Prix exact, en FCFA.', 1010, 475, 50, { p: prog(lt, 10.4, 11.3), alpha: cD, stagger: 0.1, accent: 'FCFA.', accentColor: PAL.gold });
  }
  watermark(ctx, prog(lt, 0.2, 0.8));
}

function watermark(ctx, alpha) {
  if (alpha <= 0) return;
  ctx.save(); ctx.globalAlpha = alpha * 0.9;
  logoMark(ctx, 60, 48, 34, alpha);
  ctx.fillStyle = PAL.ink; ctx.font = font(700, 20, DISPLAY); ctx.textBaseline = 'middle'; ctx.textAlign = 'left';
  ctx.fillText('MediTike', 106, 66);
  ctx.restore();
}

/* ───────────────────────── S3b · PHARMACIES DE GARDE ───────────────────────── */
const DUTY_PINS = [[70, 90], [180, 60], [260, 150], [120, 200], [230, 250]];
const DUTY_ROWS = [['SANTE', 'Près de NOPATO · Lomé'], ['AKOFA', 'Av. Maman N’Danida Amoutivé'], ['CENTRE', 'ASSIVITO, face WATT']];

function drawDutyScreen(ctx, lt) {
  screenBase(ctx, 1, 'Pharmacies de garde', { badge: 'CE SOIR' });
  // carte
  ctx.save();
  rr(ctx, 20, 118, 320, 300, 16); ctx.clip();
  ctx.fillStyle = '#E6EFE9'; ctx.fillRect(20, 118, 320, 300);
  ctx.strokeStyle = 'rgba(14,42,30,0.12)'; ctx.lineWidth = 3; ctx.lineCap = 'round';
  [[20, 200, 340, 190], [20, 330, 340, 345], [100, 118, 110, 418], [250, 118, 255, 418]].forEach(([x1, y1, x2, y2]) => {
    ctx.beginPath(); ctx.moveTo(x1, y1); ctx.lineTo(x2, y2); ctx.stroke();
  });
  DUTY_PINS.forEach(([x, y], i) => {
    const p = easeOutBack(prog(lt, 0.9 + i * 0.18, 1.3 + i * 0.18), 1.6);
    if (p <= 0) return;
    const px = 20 + x + 30, py = 118 + y + 40 + (1 - p) * -30;
    const ring = prog(lt, 1.3 + i * 0.18, 2.3 + i * 0.18);
    if (ring > 0 && ring < 1) {
      ctx.strokeStyle = `rgba(46,209,134,${(1 - ring) * 0.7})`; ctx.lineWidth = 2;
      ctx.beginPath(); ctx.arc(px, py, 10 + ring * 40, 0, Math.PI * 2); ctx.stroke();
    }
    ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.arc(px, py, 11, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = '#fff'; ctx.lineWidth = 2; ctx.stroke();
    ctx.fillStyle = '#fff'; ctx.fillRect(px - 1.5, py - 5, 3, 10); ctx.fillRect(px - 5, py - 1.5, 10, 3);
  });
  // halon « temps réel » autour d'une épingle
  const live = 0.6 + 0.4 * Math.sin(lt * 4);
  ctx.strokeStyle = `rgba(46,209,134,${live * 0.5})`; ctx.lineWidth = 2;
  ctx.beginPath(); ctx.arc(20 + 260 + 30, 118 + 150 + 40, 20 + 6 * live, 0, Math.PI * 2); ctx.stroke();
  ctx.restore();
  // carte info
  rr(ctx, 20, 118, 320, 300, 16); ctx.strokeStyle = PAL.uiLine; ctx.lineWidth = 1; ctx.stroke();
  ctx.fillStyle = 'rgba(255,255,255,0.85)'; rr(ctx, 30, 128, 140, 26, 13); ctx.fill();
  ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.arc(44, 141, 4, 0, Math.PI * 2); ctx.fill();
  ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 11, UI); ctx.textBaseline = 'middle'; ctx.fillText('TEMPS RÉEL', 54, 142);

  // compte
  const cnt = Math.round(5 * easeOutCubic(prog(lt, 2.0, 2.9)));
  ctx.save(); ctx.globalAlpha = prog(lt, 1.9, 2.3);
  ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 17, DISPLAY); ctx.textBaseline = 'middle';
  ctx.fillText('Garde ce soir', 20, 455);
  ctx.fillStyle = PAL.emDeep; ctx.font = font(700, 17, DISPLAY); ctx.textAlign = 'right';
  ctx.fillText(`${cnt} pharmacies`, 340, 455); ctx.textAlign = 'left';
  ctx.restore();
  DUTY_ROWS.forEach((r, i) => {
    const p = prog(lt, 2.6 + i * 0.2, 3.1 + i * 0.2);
    uiCard(ctx, 20, 478 + i * 74, 320, 64, p, () => {
      ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 14, UI); ctx.textBaseline = 'middle';
      ctx.fillText(r[0], 14, 478 + i * 74 + 22);
      ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 11, UI); ctx.fillText(r[1], 14, 478 + i * 74 + 42);
      rr(ctx, 236, 478 + i * 74 + 20, 70, 24, 12); ctx.fillStyle = 'rgba(31,163,108,0.12)'; ctx.fill();
      ctx.fillStyle = PAL.emDeep; ctx.font = font(700, 10, UI); ctx.textAlign = 'center'; ctx.fillText('DE GARDE', 271, 478 + i * 74 + 32); ctx.textAlign = 'left';
    });
  });
}

function sceneDuty(ctx, t, s) {
  const d = s.voDur, lt = t - s.start;
  const cam = kf([
    { t: s.start, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + 0.9, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + 1.9, s: 1.36, fx: 1180, fy: 540, cx: 1180, cy: 560 },
    { t: s.start + d + 0.4, s: 1.36, fx: 1180, fy: 540, cx: 1180, cy: 560 },
  ], t);
  ctx.save(); applyCam(ctx, cam);
  const slide = easeInOutCubic(prog(lt, 0, 0.5));
  phone(ctx, PHONE_X, PHONE_Y, 1.0, (sc) => {
    // navigation : la liste de résultats glisse vers la gauche
    sc.save(); sc.translate(-360 * slide, 0); drawSearchScreen(sc, 12.6); sc.restore();
    sc.save(); sc.translate(360 * (1 - slide), 0); drawDutyScreen(sc, lt); sc.restore();
  }, { glow: 0.35 });
  ctx.restore();

  const cA = prog(lt, 0.2, 0.7) * (1 - prog(lt, 2.7, 3.1));
  if (cA > 0) {
    kicker(ctx, '02 — PHARMACIES DE GARDE', 150, 380, { alpha: cA, color: PAL.em });
    kinetic(ctx, 'Besoin d’une pharmacie', 150, 470, 66, { p: prog(lt, 0.2, 0.9), alpha: cA, stagger: 0.1 });
    kinetic(ctx, 'de garde ce soir ?', 150, 545, 66, { p: prog(lt, 0.5, 1.2), alpha: cA, accent: 'ce soir ?', accentColor: PAL.gold, stagger: 0.1 });
  }
  const cB = prog(lt, 2.9, 3.4);
  if (cB > 0) {
    kicker(ctx, 'TEMPS RÉEL', 150, 380, { alpha: cB, color: PAL.em, dot: true });
    kinetic(ctx, 'Elles sont toutes là,', 150, 470, 66, { p: prog(lt, 2.9, 3.7), alpha: cB, stagger: 0.1 });
    kinetic(ctx, 'en temps réel.', 150, 545, 66, { p: prog(lt, 3.3, 4.1), alpha: cB, stagger: 0.1, accent: 'réel.', accentColor: PAL.em, color: PAL.dim });
  }
  watermark(ctx, 1);
}

/* ───────────────────────── S3c · DEMANDE ───────────────────────── */
const NOTIF_PINS = [
  [640, 300, 'Pharmacie du Soleil'], [560, 540, 'Santé'], [640, 800, 'Pharmacie Centrale'],
  [900, 950, 'AKOFA'], [1240, 990, 'CRISTAL'], [1560, 950, 'L’OCAM'],
];

function drawRequestScreen(ctx, lt) {
  const sent = lt > 4.05;
  if (sent) { drawSentScreen(ctx, lt); return; }
  screenBase(ctx, 2, 'Décrivez votre besoin');
  // champ médicament
  const full = 'Amoxicilline 500';
  const typed = full.slice(0, Math.floor(prog(lt, 0.7, 1.8) * full.length));
  uiCard(ctx, 20, 150, 320, 78, prog(lt, 0.3, 0.6), () => {
    ctx.fillStyle = PAL.uiDim; ctx.font = font(600, 11, UI); ctx.textBaseline = 'middle'; ctx.fillText('MÉDICAMENT', 14, 166);
    ctx.fillStyle = PAL.uiInk; ctx.font = font(600, 16, UI);
    ctx.fillText(typed || ' ', 14, 200);
    if (lt > 0.6 && lt < 1.9 && Math.floor(lt * 3) % 2 === 0) { ctx.fillStyle = PAL.emDeep; ctx.fillRect(14 + measure(ctx, typed) + 1, 190, 2, 20); }
  });
  // ordonnance (toggle)
  const tg = easeInOutCubic(prog(lt, 2.1, 2.5));
  uiCard(ctx, 20, 240, 320, 60, prog(lt, 1.8, 2.1), () => {
    ctx.strokeStyle = PAL.uiDim; ctx.lineWidth = 1.8; ctx.lineCap = 'round';
    rr(ctx, 14, 257, 24, 24, 5); ctx.stroke();
    ctx.beginPath(); ctx.arc(26, 267, 4, 0, Math.PI * 2); ctx.stroke();
    ctx.fillStyle = PAL.uiInk; ctx.font = font(500, 13, UI); ctx.textBaseline = 'middle';
    ctx.fillText('Joindre une ordonnance (photo)', 48, 270);
    // interrupteur
    rr(ctx, 282, 258, 34, 22, 11); ctx.fillStyle = lerpColor('#D9E2DC', '#1FA36C', tg); ctx.fill();
    ctx.fillStyle = '#fff'; ctx.beginPath(); ctx.arc(293 + 12 * tg, 269, 9, 0, Math.PI * 2); ctx.fill();
  });
  // puce garde
  uiCard(ctx, 20, 312, 320, 44, prog(lt, 2.4, 2.7), () => {
    ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.arc(26, 334, 7, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = '#fff'; ctx.lineWidth = 1.8; ctx.lineCap = 'round'; ctx.lineJoin = 'round';
    ctx.beginPath(); ctx.moveTo(22, 334); ctx.lineTo(25, 337); ctx.lineTo(30, 331); ctx.stroke();
    ctx.fillStyle = PAL.uiInk; ctx.font = font(600, 12, UI); ctx.textBaseline = 'middle';
    ctx.fillText('Aux pharmacies de garde autour de vous', 40, 335);
  });
  const bp = prog(lt, 2.7, 3.0);
  const pressed = lt > 3.95 && lt < 4.2 ? 1 - prog(lt, 3.95, 4.2) : 0;
  uiButton(ctx, 20, 640, 320, 54, 'Envoyer ma demande', bp, { pressed });
}

function drawSentScreen(ctx, lt) {
  const p = prog(lt, 4.05, 4.6);
  screenBase(ctx, 2, 'Vos demandes', { badge: 'EN COURS' });
  // coche
  const e = easeOutBack(prog(lt, 4.2, 4.8), 1.3);
  ctx.save(); ctx.translate(180, 330); ctx.scale(e, e);
  ctx.fillStyle = 'rgba(31,163,108,0.1)'; ctx.beginPath(); ctx.arc(0, 0, 76, 0, Math.PI * 2); ctx.fill();
  ctx.strokeStyle = PAL.emDeep; ctx.lineWidth = 7; ctx.lineCap = 'round'; ctx.lineJoin = 'round';
  ctx.beginPath(); ctx.arc(0, 0, 60, -Math.PI / 2, -Math.PI / 2 + Math.PI * 2 * easeOutCubic(prog(lt, 4.25, 4.9))); ctx.stroke();
  const ck = prog(lt, 4.7, 5.1);
  if (ck > 0) { ctx.beginPath(); ctx.moveTo(-24, 2); ctx.lineTo(-6, 20 * ck + 2 * (1 - ck)); ctx.lineTo(-6 + 36 * ck, 20 - 36 * ck); ctx.stroke(); }
  ctx.restore();
  ctx.save(); ctx.globalAlpha = prog(lt, 4.6, 4.9);
  ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 24, DISPLAY); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
  ctx.fillText('Demande envoyée !', 180, 450);
  ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 13, UI);
  ctx.fillText('Aux pharmacies de garde autour de vous', 180, 480); ctx.textAlign = 'left';
  ctx.restore();
  // mini carte récap
  uiCard(ctx, 40, 520, 280, 70, prog(lt, 5.0, 5.4), () => {
    ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 13, UI); ctx.textBaseline = 'middle'; ctx.fillText('Amoxicilline 500', 14, 540);
    ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 11, UI); ctx.fillText('Ordonnance jointe · Garde ce soir', 14, 562);
  });
  // compteur de notifications
  const n = Math.min(6, Math.floor(prog(lt, 5.0, 6.6) * 6));
  ctx.save(); ctx.globalAlpha = prog(lt, 5.0, 5.3);
  ctx.fillStyle = PAL.uiDim; ctx.font = font(600, 12, UI); ctx.textAlign = 'center';
  ctx.fillText(`${n} pharmaciens notifiés`, 180, 630); ctx.textAlign = 'left'; ctx.restore();
}

function lerpColor(a, b, p) {
  const pa = [1, 3, 5].map(i => parseInt(a.slice(i, i + 2), 16));
  const pb = [1, 3, 5].map(i => parseInt(b.slice(i, i + 2), 16));
  return `rgb(${pa.map((v, i) => Math.round(lerp(v, pb[i], p))).join(',')})`;
}

function sceneRequest(ctx, t, s) {
  const d = s.voDur, lt = t - s.start;
  const cam = kf([
    { t: s.start, s: 1.36, fx: 1180, fy: 540, cx: 1180, cy: 560 },
    { t: s.start + 0.6, s: 1.36, fx: 1180, fy: 540, cx: 1180, cy: 560 },
    { t: s.start + 1.6, s: 1.55, fx: 1180, fy: 430, cx: 1140, cy: 470 },
    { t: s.start + 4.4, s: 1.55, fx: 1180, fy: 430, cx: 1140, cy: 470 },
    { t: s.start + 5.5, s: 0.86, fx: 1180, fy: 560, cx: 1180, cy: 560 },
    { t: s.start + d + 0.5, s: 0.86, fx: 1180, fy: 560, cx: 1180, cy: 560 },
  ], t);
  ctx.save(); applyCam(ctx, cam);

  // Pharmaciens autour (apparaissent quand la caméra dézoome)
  const pinP = prog(lt, 4.5, 5.2);
  NOTIF_PINS.forEach(([x, y, name], i) => {
    const p = easeOutBack(prog(lt, 4.5 + i * 0.07, 5.0 + i * 0.07), 1.4);
    if (p <= 0) return;
    ctx.save(); ctx.translate(x, y); ctx.scale(p, p);
    ctx.fillStyle = 'rgba(255,255,255,0.06)'; ctx.beginPath(); ctx.arc(0, 0, 34, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = 'rgba(255,255,255,0.14)'; ctx.lineWidth = 1.5; ctx.stroke();
    // croix pharmacie
    ctx.fillStyle = PAL.em; ctx.fillRect(-3, -12, 6, 24); ctx.fillRect(-12, -3, 24, 6);
    // arrivée d'une notification
    const arr = prog(lt, 5.4 + i * 0.12, 5.6 + i * 0.12);
    if (arr > 0 && arr < 1) { ctx.strokeStyle = `rgba(46,209,134,${1 - arr})`; ctx.lineWidth = 3; ctx.beginPath(); ctx.arc(0, 0, 34 + arr * 50, 0, Math.PI * 2); ctx.stroke(); }
    const badge = prog(lt, 5.5 + i * 0.12, 5.8 + i * 0.12);
    if (badge > 0) {
      ctx.save(); ctx.translate(26, -26); ctx.scale(easeOutBack(badge, 1.5), easeOutBack(badge, 1.5));
      ctx.fillStyle = PAL.gold; ctx.beginPath(); ctx.arc(0, 0, 12, 0, Math.PI * 2); ctx.fill();
      ctx.fillStyle = '#0E2A1E'; ctx.font = font(800, 13, UI); ctx.textAlign = 'center'; ctx.textBaseline = 'middle'; ctx.fillText('1', 0, 1);
      ctx.restore();
    }
    ctx.fillStyle = 'rgba(245,240,228,0.85)'; ctx.font = font(600, 15, UI); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
    ctx.fillText(name, 0, 56);
    ctx.restore();
  });

  phone(ctx, PHONE_X, PHONE_Y, 1.0, (sc) => drawRequestScreen(sc, lt), { glow: 0.35 });

  // curseur → bouton envoyer
  if (lt > 3.0 && lt < 4.3) {
    const c = cursorPath(ctx, pw(320, 760), pw(330, 700), pw(180, 667), prog(lt, 3.0, 3.6));
    cursor(ctx, c.x, c.y, prog(lt, 3.7, 4.0), lt > 3.62 && lt < 3.78 ? 1 : 0);
  }
  // particules de notification : du bouton vers les pharmaciens
  NOTIF_PINS.forEach(([x, y], i) => {
    const p = prog(lt, 5.0 + i * 0.12, 5.7 + i * 0.12);
    if (p <= 0 || p >= 1) return;
    const from = pw(180, 667), mid = { x: (from.x + x) / 2, y: Math.min(from.y, y) - 220 };
    const pos = bezierPoint(from, mid, { x, y }, easeInOutCubic(p));
    ctx.save(); ctx.globalCompositeOperation = 'lighter';
    ctx.fillStyle = PAL.em; ctx.shadowColor = PAL.em; ctx.shadowBlur = 18;
    ctx.beginPath(); ctx.arc(pos.x, pos.y, 6, 0, Math.PI * 2); ctx.fill(); ctx.restore();
  });
  ctx.restore();

  // légendes
  const cA = prog(lt, 0.3, 0.8) * (1 - prog(lt, 3.9, 4.3));
  if (cA > 0) {
    kicker(ctx, '03 — DEMANDE', 150, 380, { alpha: cA, color: PAL.em });
    kinetic(ctx, 'Introuvable ?', 150, 470, 64, { p: prog(lt, 0.3, 1.0), alpha: cA, stagger: 0.2 });
    kinetic(ctx, 'Une seule demande.', 150, 545, 64, { p: prog(lt, 1.0, 1.8), alpha: cA, accent: 'demande.', accentColor: PAL.gold, stagger: 0.2 });
  }
  const cB = prog(lt, 4.9, 5.4);
  if (cB > 0) {
    kicker(ctx, 'NOTIFICATIONS', 150, 150, { alpha: cB, color: PAL.em, dot: true });
    kinetic(ctx, 'Tous les pharmaciens', 150, 220, 48, { p: prog(lt, 4.9, 5.6), alpha: cB, stagger: 0.1 });
    kinetic(ctx, 'partenaires notifiés.', 150, 276, 48, { p: prog(lt, 5.3, 6.0), alpha: cB, color: PAL.dim, stagger: 0.1 });
  }
  watermark(ctx, 1);
}

/* ───────────────────────── S3d · RÉPONSES ───────────────────────── */
const ANSWERS = [
  ['Pharmacie du Soleil', 'Adawlato · à 1,4 km', 2800, 0.9],
  ['Santé', 'Nyékopé · à 2,1 km', 3000, 1.3],
  ['Pharmacie Centrale', 'Tokoin · à 0,8 km', 2500, 1.7],
];

function drawAnswersScreen(ctx, lt, final) {
  const nNew = ANSWERS.filter((a, i) => lt > a[3] || final).length;
  screenBase(ctx, 2, 'Nouvelles réponses', { badge: nNew > 0 ? `${nNew} NOUVEAU${nNew > 1 ? 'X' : ''}` : null });
  ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 12, UI); ctx.textBaseline = 'middle';
  ctx.fillText('Amoxicilline 500 · il y a 2 min', 20, 135);
  ANSWERS.forEach((a, i) => {
    const p = prog(lt, a[3], a[3] + 0.5);
    const chosen = (lt > 3.5 || final) && i === 2;
    uiCard(ctx, 20, 156 + i * 150, 320, 138, final ? 1 : p, () => {
      if (chosen) { ctx.fillStyle = 'rgba(31,163,108,0.08)'; ctx.fillRect(0, 156 + i * 150, 320, 138); }
      // avatar
      ctx.fillStyle = 'rgba(31,163,108,0.12)'; ctx.beginPath(); ctx.arc(38, 156 + i * 150 + 34, 20, 0, Math.PI * 2); ctx.fill();
      ctx.fillStyle = PAL.emDeep; ctx.fillRect(36, 156 + i * 150 + 22, 4, 24); ctx.fillRect(26, 156 + i * 150 + 32, 24, 4);
      ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 14, UI); ctx.textBaseline = 'middle'; ctx.fillText(a[0], 66, 156 + i * 150 + 28);
      ctx.fillStyle = PAL.uiDim; ctx.font = font(500, 11, UI); ctx.fillText(a[1], 66, 156 + i * 150 + 48);
      ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 18, UI); ctx.fillText(`${fmtFCFA(a[2])} FCFA`, 14, 156 + i * 150 + 84);
      if (chosen) { rr(ctx, 200, 156 + i * 150 + 70, 106, 22, 11); ctx.fillStyle = PAL.gold; ctx.fill(); ctx.fillStyle = '#0E2A1E'; ctx.font = font(800, 10, UI); ctx.textAlign = 'center'; ctx.fillText('LE MOINS CHER', 253, 156 + i * 150 + 81); ctx.textAlign = 'left'; }
      // boutons
      const bp = final ? 1 : prog(lt, 4.0 + i * 0.08, 4.4 + i * 0.08);
      if (bp > 0) {
        const sent = (lt > 5.3 || final) && chosen;
        rr(ctx, 14, 156 + i * 150 + 100, 138, 32, 16); ctx.fillStyle = '#0E2A1E'; ctx.globalAlpha = bp; ctx.fill(); ctx.globalAlpha = 1;
        ctx.fillStyle = '#fff'; ctx.font = font(700, 11, UI); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
        ctx.fillText('Appeler', 83, 156 + i * 150 + 117);
        rr(ctx, 168, 156 + i * 150 + 100, 138, 32, 16); ctx.fillStyle = sent ? '#1FA36C' : 'rgba(31,163,108,0.12)'; ctx.globalAlpha = bp; ctx.fill(); ctx.globalAlpha = 1;
        ctx.fillStyle = sent ? '#fff' : PAL.emDeep; ctx.fillText(sent ? '✓ Message envoyé' : 'WhatsApp', 237, 156 + i * 150 + 117); ctx.textAlign = 'left';
      }
    });
    if (chosen && !final) { rr(ctx, 20, 156 + i * 150, 320, 138, 16); ctx.strokeStyle = PAL.emDeep; ctx.lineWidth = 2.5; ctx.stroke(); }
  });
}

function sceneAnswers(ctx, t, s) {
  const d = s.voDur, lt = t - s.start;
  const cam = kf([
    { t: s.start, s: 0.86, fx: 1180, fy: 560, cx: 1180, cy: 560 },
    { t: s.start + 0.6, s: 1.36, fx: 1180, fy: 520, cx: 1140, cy: 560 },
    { t: s.start + 1.5, s: 1.5, fx: 1180, fy: 470, cx: 1140, cy: 520 },
    { t: s.start + 6.3, s: 1.5, fx: 1180, fy: 470, cx: 1140, cy: 520 },
    { t: s.start + 7.0, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + d + 0.5, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
  ], t);
  const mainAlpha = 1 - easeInOutCubic(prog(lt, 6.6, 7.05));
  if (mainAlpha > 0) {
    ctx.save(); ctx.globalAlpha = mainAlpha; applyCam(ctx, cam);
    phone(ctx, PHONE_X, PHONE_Y, 1.0, (sc) => drawAnswersScreen(sc, lt, false), { glow: 0.35 });
    // curseur : choisit la moins chère puis WhatsApp
    if (lt > 2.9 && lt < 3.8) {
      const c = cursorPath(ctx, pw(320, 600), pw(340, 520), pw(160, 486), prog(lt, 2.9, 3.45));
      cursor(ctx, c.x, c.y, prog(lt, 3.45, 3.75), lt > 3.4 && lt < 3.55 ? 1 : 0);
    }
    if (lt > 4.5 && lt < 5.8) {
      const c = cursorPath(ctx, pw(160, 486), pw(250, 560), pw(237, 545), prog(lt, 4.5, 5.15));
      cursor(ctx, c.x, c.y, prog(lt, 5.15, 5.45), lt > 5.1 && lt < 5.25 ? 1 : 0);
    }
    // bulles WhatsApp flottant à droite du téléphone
    const b1 = prog(lt, 5.6, 6.0), b2 = prog(lt, 6.2, 6.6);
    if (b1 > 0) {
      const at = pw(372, 400);
      ctx.save(); ctx.translate(at.x + 20, at.y); ctx.scale(easeOutBack(b1, 1.3), easeOutBack(b1, 1.3));
      rr(ctx, 0, 0, 300, 56, 16); ctx.fillStyle = '#E7F8EC'; ctx.fill();
      ctx.fillStyle = PAL.uiInk; ctx.font = font(500, 13, UI); ctx.textBaseline = 'middle';
      ctx.fillText('Bonjour, avez-vous de', 14, 20); ctx.fillText('l’Amoxicilline 500 ? ✓', 14, 38);
      ctx.restore();
    }
    if (b2 > 0) {
      const at = pw(372, 475);
      ctx.save(); ctx.translate(at.x - 30, at.y); ctx.scale(easeOutBack(b2, 1.3), easeOutBack(b2, 1.3));
      rr(ctx, 0, 0, 300, 56, 16); ctx.fillStyle = 'rgba(46,209,134,0.18)'; ctx.fill();
      ctx.strokeStyle = 'rgba(46,209,134,0.4)'; ctx.lineWidth = 1; ctx.stroke();
      ctx.fillStyle = PAL.ink; ctx.font = font(500, 13, UI); ctx.textBaseline = 'middle';
      ctx.fillText('Oui, disponible. 2 500 FCFA,', 14, 20); ctx.fillText('je vous garde ça. ✓', 14, 38);
      ctx.restore();
    }
    ctx.restore();
  }

  // légendes phase 1
  const cA = prog(lt, 0.3, 0.8) * (1 - prog(lt, 3.3, 3.7));
  if (cA > 0) {
    kicker(ctx, '04 — RÉPONSES', 150, 380, { alpha: cA, color: PAL.em });
    kinetic(ctx, 'Ils répondent', 150, 470, 68, { p: prog(lt, 0.3, 1.0), alpha: cA, stagger: 0.1 });
    kinetic(ctx, 'en quelques minutes.', 150, 545, 68, { p: prog(lt, 0.7, 1.5), alpha: cA, color: PAL.dim, stagger: 0.1 });
  }
  const cB = prog(lt, 3.6, 4.1) * (1 - prog(lt, 6.4, 6.9));
  if (cB > 0) {
    kicker(ctx, 'CONTACT DIRECT', 150, 380, { alpha: cB, color: PAL.em });
    kinetic(ctx, 'Vous appelez, ou vous', 150, 455, 54, { p: prog(lt, 3.6, 4.3), alpha: cB, stagger: 0.1 });
    kinetic(ctx, 'écrivez sur WhatsApp.', 150, 520, 54, { p: prog(lt, 4.0, 4.8), alpha: cB, accent: 'WhatsApp.', accentColor: '#3FD77C', stagger: 0.1 });
  }

  // ── Line-up final : trois téléphones ──
  const lineP = prog(lt, 7.0, 7.4);  if (lineP > 0) {
    const phones = [
      { x: 480, rot: -0.1, sc: 0.78, delay: 0.25, draw: sc => drawDutyScreen(sc, 6) },
      { x: 960, rot: 0, sc: 0.78, delay: 0, draw: sc => drawAnswersScreen(sc, 9, true) },
      { x: 1440, rot: 0.1, sc: 0.78, delay: 0.5, draw: sc => drawSearchScreen(sc, 12.6) },
    ];
    phones.forEach((ph, i) => {
      const p = easeOutBack(prog(lt, 7.0 + ph.delay, 7.7 + ph.delay), 1.2);
      if (p <= 0) return;
      const y = lerp(1300, 580, p);
      phone(ctx, ph.x, y, ph.sc, ph.draw, { rot: ph.rot, shadow: 0.8 });
    });
    // badges
    const badges = [['TEMPS RÉEL', 300, 1000, 8.1], ['PRIX EN FCFA', 960, 1000, 8.3], ['MESSAGE DIRECT', 1620, 1000, 8.5]];
    badges.forEach(([txt, x, y, t0]) => {
      const p = prog(lt, t0, t0 + 0.4);
      if (p <= 0) return;
      ctx.save(); ctx.translate(x, y + (1 - easeOutBack(p)) * 20); ctx.globalAlpha = p;
      pill(ctx, txt, -90, 0, { size: 15, h: 38, weight: 700, color: PAL.ink, bg: 'rgba(255,255,255,0.08)', border: 'rgba(255,255,255,0.14)', dot: true, padX: 20 });
      ctx.restore();
    });
    const cC = prog(lt, 7.5, 8.0);
    kicker(ctx, '3 ÉTAPES · 30 SECONDES', 960, 150, { alpha: cC, color: PAL.em, align: 'center', size: 18, tracking: 5 });
    kinetic(ctx, 'Et vous repartez avec votre traitement.', 960, 225, 54, { p: prog(lt, 7.5, 8.6), alpha: cC, align: 'center', stagger: 0.04, accent: 'traitement.', accentColor: PAL.gold });
  }
}

/* ───────────────────────── S4 · CONFIANCE ───────────────────────── */
function shieldPoints() {
  // bouclier (polyline échantillonnée) centré sur 0,0
  const pts = [];
  const left = [[0, -200], [-70, -175], [-160, -150]];
  const right = [[160, -150], [70, -175], [0, -200]];
  const sample = (p0, p1, p2, p3, n, arr) => { for (let i = 1; i <= n; i++) { const t = i / n, u = 1 - t; arr.push([u * u * u * p0[0] + 3 * u * u * t * p1[0] + 3 * u * t * t * p2[0] + t * t * t * p3[0], u * u * u * p0[1] + 3 * u * u * t * p1[1] + 3 * u * t * t * p2[1] + t * t * t * p3[1]]); } };
  const all = [[0, -200]];
  sample([0, -200], [-70, -185], [-120, -165], [-160, -150], 8, all);
  sample([-160, -150], [-165, -40], [-150, 90], [-100, 150], 10, all);
  sample([-100, 150], [-60, 195], [-25, 220], [0, 232], 6, all);
  sample([0, 232], [25, 220], [60, 195], [100, 150], 6, all);
  sample([100, 150], [150, 90], [165, -40], [160, -150], 10, all);
  sample([160, -150], [120, -165], [70, -185], [0, -200], 8, all);
  return all;
}

function polyPath(ctx, pts, cx, cy, p) {
  let total = 0; const segs = [];
  for (let i = 0; i < pts.length - 1; i++) { const l = Math.hypot(pts[i + 1][0] - pts[i][0], pts[i + 1][1] - pts[i][1]); segs.push(l); total += l; }
  let remain = total * clamp(p);
  ctx.beginPath(); ctx.moveTo(cx + pts[0][0], cy + pts[0][1]);
  for (let i = 0; i < segs.length && remain > 0; i++) {
    const f = Math.min(1, remain / segs[i]);
    ctx.lineTo(cx + lerp(pts[i][0], pts[i + 1][0], f), cy + lerp(pts[i][1], pts[i + 1][1], f)); remain -= segs[i];
  }
  ctx.stroke();
}

function sceneTrust(ctx, t, s) {
  const d = s.voDur, lt = t - s.start, c = f => f * d;
  const cam = kf([
    { t: s.start, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + d, s: 1.04, fx: 960, fy: 540, cx: 960, cy: 540 },
  ], t);
  ctx.save(); applyCam(ctx, cam);

  // texte
  const pA = prog(lt, 0.15, 0.9);
  kinetic(ctx, 'Vos données', 150, 440, 96, { p: pA, stagger: 0.2 });
  kinetic(ctx, 'restent les vôtres.', 150, 545, 96, { p: prog(lt, 0.45, 1.3), accent: 'vôtres.', accentColor: PAL.gold, stagger: 0.2 });
  const pB = prog(lt, c(0.42), c(0.55));
  if (pB > 0) kinetic(ctx, 'Prescriptions protégées,', 154, 660, 40, { p: pB, color: PAL.dim, weight: 500, family: UI, stagger: 0.05, rise: 0.5 });
  const pC = prog(lt, c(0.6), c(0.72));
  if (pC > 0) {
    ctx.save(); ctx.globalAlpha = pC;
    ctx.fillStyle = PAL.dim; ctx.font = font(500, 40, UI); ctx.textBaseline = 'alphabetic';
    ctx.fillText('effacées après', 154, 720); ctx.restore();
    const n = Math.round(72 * easeOutCubic(prog(lt, c(0.62), c(0.82))));
    ctx.save(); ctx.globalAlpha = pC;
    ctx.fillStyle = PAL.gold; ctx.font = font(700, 96, DISPLAY); ctx.textBaseline = 'alphabetic';
    ctx.fillText(`${n} h`, 154 + measure(ctx, 'effacées après ') * 40 / 40 + 14, 728);
    ctx.restore();
  }

  // bouclier
  const cx = 1340, cy = 540;
  const drawP = easeInOutCubic(prog(lt, 0.6, 2.4));
  if (drawP > 0) {
    ctx.save();
    ctx.lineCap = 'round'; ctx.lineJoin = 'round';
    ctx.strokeStyle = 'rgba(255,255,255,0.05)'; ctx.lineWidth = 26;
    polyPath(ctx, shieldPoints(), cx, cy, 1);
    const g = ctx.createLinearGradient(cx - 170, cy - 200, cx + 170, cy + 230);
    g.addColorStop(0, PAL.gold); g.addColorStop(0.6, PAL.em); g.addColorStop(1, PAL.emDeep);
    ctx.strokeStyle = g; ctx.lineWidth = 6;
    polyPath(ctx, shieldPoints(), cx, cy, drawP);
    // remplissage intérieur progressif
    if (drawP >= 1) {
      ctx.globalAlpha = 0.12 * prog(lt, 2.4, 3.0);
      ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.moveTo(cx, cy - 200);
      shieldPoints().forEach(p => ctx.lineTo(cx + p[0], cy + p[1])); ctx.closePath(); ctx.fill();
    }
    ctx.restore();
  }
  // cadenas
  const lockP = easeOutBack(prog(lt, 2.4, 3.0), 1.4);
  if (lockP > 0) {
    ctx.save(); ctx.translate(cx, cy + 10); ctx.scale(lockP, lockP);
    ctx.fillStyle = 'rgba(255,255,255,0.06)'; ctx.beginPath(); ctx.arc(0, 0, 110, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = PAL.ink; ctx.lineWidth = 9; ctx.lineCap = 'round';
    ctx.beginPath(); ctx.arc(0, -22, 34, Math.PI, 0); ctx.stroke();
    rr(ctx, -48, -22, 96, 80, 18); ctx.fillStyle = PAL.ink; ctx.fill();
    ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.arc(0, 14, 9, 0, Math.PI * 2); ctx.fill();
    ctx.fillRect(-4, 18, 8, 22);
    ctx.restore();
  }
  // prescription qui se dissout
  const cardIn = easeOutCubic(prog(lt, c(0.5), c(0.58)));
  const cardOut = prog(lt, c(0.66), c(0.92));
  if (cardIn > 0 && cardOut < 1) {
    ctx.save(); ctx.globalAlpha = cardIn * (1 - cardOut);
    ctx.translate(cx + 10, cy + 190); ctx.rotate(-0.08);
    rr(ctx, -80, -46, 160, 92, 12); ctx.fillStyle = '#fff'; ctx.fill();
    ctx.fillStyle = PAL.uiDim; ctx.font = font(700, 10, UI); ctx.fillText('ORDONNANCE', -62, -26);
    for (let i = 0; i < 3; i++) { ctx.fillStyle = 'rgba(14,42,30,0.25)'; ctx.fillRect(-62, -8 + i * 14, 124 - (i % 2) * 40, 4); }
    ctx.restore();
  }
  if (cardOut > 0) {
    const rnd = mulberry32(5);
    ctx.save(); ctx.globalCompositeOperation = 'lighter';
    for (let i = 0; i < 40; i++) {
      const ox = cx - 80 + rnd() * 160, oy = cy + 146 + rnd() * 92;
      const px = ox + (rnd() - 0.5) * 240 * cardOut, py = oy - 200 * easeInCubic(cardOut) * (0.5 + rnd());
      ctx.globalAlpha = (1 - cardOut) * 0.9; ctx.fillStyle = i % 3 === 0 ? PAL.gold : PAL.em;
      ctx.fillRect(px, py, 4, 4);
    }
    ctx.restore();
  }
  ctx.restore();
  watermark(ctx, 1 - prog(lt, d - 0.4, d));
}

/* ───────────────────────── S5 · APPEL À L'ACTION ───────────────────────── */
function sceneCta(ctx, t, s) {
  const d = s.voDur, lt = t - s.start;
  const cam = kf([
    { t: s.start, s: 1.0, fx: 960, fy: 540, cx: 960, cy: 540 },
    { t: s.start + s.dur, s: 1.05, fx: 960, fy: 540, cx: 960, cy: 540 },
  ], t);
  ctx.save(); applyCam(ctx, cam);
  flash(ctx, 0.7 * (1 - easeOutCubic(prog(lt, 0, 0.4))));
  streaks(ctx, 960, 360, prog(lt, 0, 1.1), 16);
  const pop = easeOutBack(prog(lt, 0.05, 0.7), 1.3);
  const ls = 200 * lerp(0.4, 1, pop);
  ctx.save(); ctx.globalCompositeOperation = 'lighter';
  const g = ctx.createRadialGradient(960, 360, 10, 960, 360, 460);
  g.addColorStop(0, `rgba(46,209,134,${0.3 * Math.exp(-lt * 0.8)})`); g.addColorStop(1, 'rgba(46,209,134,0)');
  ctx.fillStyle = g; ctx.fillRect(300, -200, 1320, 1200); ctx.restore();
  logoMark(ctx, 960 - ls / 2, 360 - ls / 2, ls, 1, 0.6);

  const grad = ctx.createLinearGradient(0, 560, 0, 700);
  grad.addColorStop(0, '#F7F1E2'); grad.addColorStop(0.6, PAL.gold); grad.addColorStop(1, PAL.goldDeep);
  letters(ctx, 'MediTike', 960, 680, 140, { p: prog(lt, 0.5, 1.3), color: grad, align: 'center', stagger: 0.07 });
  kinetic(ctx, 'La santé, au bon endroit.', 960, 760, 50, { p: prog(lt, 1.3, 2.1), color: PAL.ink, weight: 500, family: UI, align: 'center', stagger: 0.03 });

  // boutons
  const bp = prog(lt, 2.6, 3.2), bp2 = prog(lt, 3.0, 3.6);
  if (bp > 0) {
    ctx.save(); ctx.translate(560, 870 + (1 - easeOutBack(bp)) * 30); ctx.globalAlpha = bp;
    rr(ctx, -200, -32, 400, 64, 32); ctx.fillStyle = PAL.emDeep; ctx.fill();
    ctx.shadowColor = 'rgba(46,209,134,0.4)'; ctx.shadowBlur = 30; ctx.strokeStyle = 'rgba(46,209,134,0.0)'; ctx.lineWidth = 1; ctx.stroke(); ctx.shadowColor = 'transparent';
    ctx.strokeStyle = '#fff'; ctx.lineWidth = 2.2; ctx.lineCap = 'round'; ctx.lineJoin = 'round';
    ctx.beginPath(); ctx.moveTo(-150, -8); ctx.lineTo(-150, 8); ctx.moveTo(-158, 0); ctx.lineTo(-150, 8); ctx.lineTo(-142, 0); ctx.moveTo(-160, 16); ctx.lineTo(-140, 16); ctx.stroke();
    ctx.fillStyle = '#fff'; ctx.font = font(700, 22, UI); ctx.textBaseline = 'middle'; ctx.textAlign = 'center';
    ctx.fillText('Télécharger l’application', 16, 2); ctx.restore();
  }
  if (bp2 > 0) {
    ctx.save(); ctx.translate(1360, 870 + (1 - easeOutBack(bp2)) * 30); ctx.globalAlpha = bp2;
    rr(ctx, -240, -32, 480, 64, 32); ctx.fillStyle = 'rgba(255,255,255,0.06)'; ctx.fill();
    ctx.strokeStyle = 'rgba(255,255,255,0.18)'; ctx.lineWidth = 1.5; ctx.stroke();
    ctx.fillStyle = PAL.gold; ctx.font = font(600, 24, UI); ctx.textBaseline = 'middle'; ctx.textAlign = 'center';
    ctx.fillText('medi-tike.vercel.app', 0, 2); ctx.restore();
  }
  const kp = prog(lt, 3.6, 4.2);
  kicker(ctx, 'WEB  ·  MOBILE ANDROID', 960, 970, { alpha: kp, color: PAL.dim, align: 'center', size: 16, tracking: 4 });
  ctx.restore();
}
