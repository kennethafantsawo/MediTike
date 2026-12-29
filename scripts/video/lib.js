/* MediTike film — bibliothèque de primitives motion design (canvas 2D).
   Tout est déterministe en fonction de t (temps du film) : chaque frame est
   redessinée intégralement, sans état aléatoire non seedé. */
'use strict';

const W = 1920, H = 1080;

const PAL = {
  ink: '#F5F0E4',      // crème (texte principal)
  dim: '#9DBBAE',      // texte secondaire
  faint: '#5F7F70',
  em: '#2ED186',       // émeraude vif
  emDeep: '#1FA36C',
  emDark: '#0F5132',
  gold: '#D9B973',
  goldDeep: '#B89968',
  goldDark: '#8A6F42',
  danger: '#E4675B',
  bg0: '#04110B',      // fond le plus sombre
  bg1: '#0A2A1D',
  uiBg: '#F2F5F1',    // UI téléphone (thème clair)
  uiCard: '#FFFFFF',
  uiInk: '#0E2A1E',
  uiDim: '#5C7A6C',
  uiLine: '#DDE6DF',
};

const DISPLAY = '"Space Grotesk", "Noto Sans", sans-serif';
const UI = '"Inter", "Noto Sans", sans-serif';

/* ───────────────────────── math / easing ───────────────────────── */
const clamp = (v, a = 0, b = 1) => Math.max(a, Math.min(b, v));
const lerp = (a, b, t) => a + (b - a) * t;
// p: progression 0..1 sur [t0, t1]
const prog = (t, t0, t1) => clamp((t - t0) / Math.max(1e-6, t1 - t0));
const easeOutExpo = x => x >= 1 ? 1 : 1 - Math.pow(2, -10 * x);
const easeInOutCubic = x => x < 0.5 ? 4 * x * x * x : 1 - Math.pow(-2 * x + 2, 3) / 2;
const easeOutCubic = x => 1 - Math.pow(1 - x, 3);
const easeOutBack = (x, s = 1.70158) => 1 + (s + 1) * Math.pow(x - 1, 3) + s * Math.pow(x - 1, 2);
const easeOutQuint = x => 1 - Math.pow(1 - x, 5);
const easeInCubic = x => x * x * x;
const smooth = x => x * x * (3 - 2 * x);

function mulberry32(a) {
  return function () {
    a |= 0; a = a + 0x6D2B79F5 | 0;
    let t = Math.imul(a ^ a >>> 15, 1 | a);
    t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t;
    return ((t ^ t >>> 14) >>> 0) / 4294967296;
  };
}

// Interpole une liste de keyframes [{t, ...vals}] avec easing.
function kf(list, t, ease = easeInOutCubic) {
  if (t <= list[0].t) return { ...list[0] };
  const last = list[list.length - 1];
  if (t >= last.t) return { ...last };
  for (let i = 0; i < list.length - 1; i++) {
    const a = list[i], b = list[i + 1];
    if (t >= a.t && t <= b.t) {
      const p = ease((t - a.t) / Math.max(1e-6, b.t - a.t));
      const out = {};
      for (const k in b) if (k !== 't') out[k] = (typeof b[k] === 'number' && typeof a[k] === 'number') ? lerp(a[k], b[k], p) : b[k];
      return out;
    }
  }
  return { ...last };
}

/* ───────────────────────── canvas helpers ───────────────────────── */
function rr(ctx, x, y, w, h, r) {
  r = Math.min(r, w / 2, h / 2);
  ctx.beginPath();
  ctx.moveTo(x + r, y);
  ctx.arcTo(x + w, y, x + w, y + h, r);
  ctx.arcTo(x + w, y + h, x, y + h, r);
  ctx.arcTo(x, y + h, x, y, r);
  ctx.arcTo(x, y, x + w, y, r);
  ctx.closePath();
}

function font(weight, size, family = DISPLAY) { return `${weight} ${size}px ${family}`; }

// Mesure la largeur d'un texte avec la police courante.
const measure = (ctx, s) => ctx.measureText(s).width;

/**
 * Typographie cinétique : mots qui montent depuis un masque, en cascade.
 * p: progression globale 0..1. Retourne la largeur totale.
 */
function kinetic(ctx, text, x, y, size, opts = {}) {
  const {
    weight = 700, family = DISPLAY, color = PAL.ink, p = 1,
    stagger = 0.35, rise = 1.1 /* × size */, align = 'left', alpha = 1,
    accent = null, accentColor = PAL.gold, tracking = 0,
  } = opts;
  ctx.font = font(weight, size, family);
  ctx.textBaseline = 'alphabetic';
  const words = text.split(' ');
  const space = measure(ctx, ' ') * (1 + tracking * 0.1);
  const widths = words.map(w => measure(ctx, w) + tracking * size * (w.length - 1));
  const total = widths.reduce((a, b) => a + b, 0) + space * (words.length - 1);
  let cx = x;
  if (align === 'center') cx = x - total / 2;
  if (align === 'right') cx = x - total;
  ctx.save();
  ctx.globalAlpha = alpha;
  const n = words.length;
  const win = Math.max(0.05, 1 - (n - 1) * stagger);
  for (let i = 0; i < n; i++) {
    const pw = easeOutQuint(clamp((p - i * stagger) / win));
    if (pw > 0) {
      const dy = (1 - pw) * size * rise;
      ctx.save();
      ctx.beginPath();
      ctx.rect(cx - size * 0.25, y - size * 1.05, widths[i] + size * 0.5, size * 1.5);
      ctx.clip();
      ctx.globalAlpha = alpha * clamp(pw * 1.6);
      const isAccent = accent && words[i].toLowerCase().replace(/[.,?!:;'"’]/g, '') === accent.toLowerCase();
      ctx.fillStyle = isAccent ? accentColor : color;
      ctx.fillText(words[i], cx + tracking * size * 0, y + dy);
      ctx.restore();
    }
    cx += widths[i] + space;
  }
  ctx.restore();
  return total;
}

// Variante lettre par lettre (titres courts / wordmark).
function letters(ctx, text, x, y, size, opts = {}) {
  const { weight = 700, family = DISPLAY, color = PAL.ink, p = 1, stagger = 0.05,
    rise = 0.9, align = 'left', alpha = 1, tracking = 0 } = opts;
  ctx.font = font(weight, size, family);
  ctx.textBaseline = 'alphabetic';
  const chars = [...text];
  const ws = chars.map(c => measure(ctx, c) + tracking);
  const total = ws.reduce((a, b) => a + b, 0);
  let cx = x;
  if (align === 'center') cx = x - total / 2;
  if (align === 'right') cx = x - total;
  const win = Math.max(0.05, 1 - (chars.length - 1) * stagger);
  ctx.save();
  for (let i = 0; i < chars.length; i++) {
    const pc = easeOutBack(clamp((p - i * stagger) / win), 1.2);
    if (pc > 0) {
      ctx.save();
      ctx.beginPath();
      ctx.rect(cx - size * 0.3, y - size * 1.05, ws[i] + size * 0.6, size * 1.5);
      ctx.clip();
      ctx.globalAlpha = alpha * clamp(pc * 2);
      ctx.fillStyle = color;
      ctx.fillText(chars[i], cx, y + (1 - pc) * size * rise);
      ctx.restore();
    }
    cx += ws[i];
  }
  ctx.restore();
  return total;
}

// Small caps label (kicker) : "LOMÉ · TOGO"
function kicker(ctx, text, x, y, opts = {}) {
  const { size = 22, color = PAL.dim, alpha = 1, tracking = 4, weight = 600, family = UI, align = 'left' } = opts;
  ctx.save();
  ctx.globalAlpha = alpha;
  ctx.font = font(weight, size, family);
  ctx.fillStyle = color;
  ctx.textBaseline = 'alphabetic';
  const chars = [...text];
  const ws = chars.map(c => measure(ctx, c) + tracking);
  const total = ws.reduce((a, b) => a + b, 0) - tracking;
  let cx = x;
  if (align === 'center') cx = x - total / 2;
  for (let i = 0; i < chars.length; i++) { ctx.fillText(chars[i], cx, y); cx += ws[i]; }
  ctx.restore();
  return total;
}

function pill(ctx, text, x, y, opts = {}) {
  const { size = 20, weight = 600, color = PAL.ink, bg = 'rgba(255,255,255,0.08)',
    padX = 16, h = 36, alpha = 1, border = null, family = UI, dot = null, dotColor = PAL.em } = opts;
  ctx.save();
  ctx.globalAlpha = alpha;
  ctx.font = font(weight, size, family);
  ctx.textBaseline = 'middle';
  const w = measure(ctx, text) + padX * 2 + (dot ? 16 : 0);
  rr(ctx, x, y - h / 2, w, h, h / 2);
  ctx.fillStyle = bg; ctx.fill();
  if (border) { ctx.strokeStyle = border; ctx.lineWidth = 1.5; ctx.stroke(); }
  let tx = x + padX;
  if (dot) {
    ctx.beginPath(); ctx.arc(x + padX + 4, y, dot, 0, Math.PI * 2);
    ctx.fillStyle = dotColor; ctx.fill();
    tx += 16;
  }
  ctx.fillStyle = color;
  ctx.fillText(text, tx, y + 1);
  ctx.restore();
  return w;
}

/* ───────────────────────── camera ───────────────────────── */
// cam: {s, fx, fy, cx, cy, rot} — le point (fx,fy) du «monde» est placé sur (cx,cy) à l'échelle s.
function applyCam(ctx, cam) {
  ctx.translate(cam.cx, cam.cy);
  ctx.scale(cam.s, cam.s);
  if (cam.rot) ctx.rotate(cam.rot);
  ctx.translate(-cam.fx, -cam.fy);
}

/* ───────────────────────── fond & texture ───────────────────────── */
function background(ctx, t, mood) {
  // mood: {top, bottom, aurora: [...], auroraAlpha, vignette}
  const g = ctx.createLinearGradient(0, 0, 0, H);
  g.addColorStop(0, mood.top);
  g.addColorStop(1, mood.bottom);
  ctx.fillStyle = g;
  ctx.fillRect(0, 0, W, H);

  ctx.save();
  ctx.globalCompositeOperation = 'lighter';
  for (const a of mood.aurora) {
    const x = W * a.x + Math.sin(t * a.sp + a.ph) * W * a.rx;
    const y = H * a.y + Math.cos(t * a.sp * 0.8 + a.ph) * H * a.ry;
    const r = Math.max(W, H) * a.r;
    const rg = ctx.createRadialGradient(x, y, 0, x, y, r);
    rg.addColorStop(0, a.c);
    rg.addColorStop(1, 'rgba(0,0,0,0)');
    ctx.globalAlpha = mood.auroraAlpha * a.a;
    ctx.fillStyle = rg;
    ctx.fillRect(0, 0, W, H);
  }
  ctx.restore();

  // Vignette
  const v = ctx.createRadialGradient(W / 2, H / 2, H * 0.35, W / 2, H / 2, H * 0.95);
  v.addColorStop(0, 'rgba(0,0,0,0)');
  v.addColorStop(1, `rgba(0,0,0,${mood.vignette ?? 0.55})`);
  ctx.fillStyle = v;
  ctx.fillRect(0, 0, W, H);
}

let grainCanvas = null;
function grain(ctx, frame) {
  if (!grainCanvas) {
    grainCanvas = document.createElement('canvas');
    grainCanvas.width = 256; grainCanvas.height = 256;
    const g = grainCanvas.getContext('2d');
    const img = g.createImageData(256, 256);
    const rnd = mulberry32(7);
    for (let i = 0; i < img.data.length; i += 4) {
      const v = 128 + (rnd() - 0.5) * 90;
      img.data[i] = img.data[i + 1] = img.data[i + 2] = v; img.data[i + 3] = 255;
    }
    g.putImageData(img, 0, 0);
  }
  const rnd = mulberry32(frame * 131 + 7);
  ctx.save();
  ctx.globalCompositeOperation = 'overlay';
  ctx.globalAlpha = 0.055;
  const ox = -Math.floor(rnd() * 256), oy = -Math.floor(rnd() * 256);
  for (let y = oy; y < H; y += 256) for (let x = ox; x < W; x += 256) ctx.drawImage(grainCanvas, x, y);
  ctx.restore();
}

/* ───────────────────────── logo ───────────────────────── */
const ASSETS = {};
function loadAssets() {
  const img = new Image();
  img.src = 'logo.svg';
  ASSETS.logo = img;
  const p = new Promise(res => { img.onload = res; img.onerror = res; });
  return p;
}

function logoMark(ctx, x, y, size, alpha = 1, glow = 0) {
  if (ASSETS.logo && ASSETS.logo.complete && ASSETS.logo.naturalWidth) {
    ctx.save();
    ctx.globalAlpha = alpha;
    if (glow > 0) {
      ctx.shadowColor = `rgba(46,209,134,${0.6 * glow})`;
      ctx.shadowBlur = 40 * glow;
    }
    // génère la version « claire » du logo via un canvas tampon teinté
    if (!ASSETS.logoLight || ASSETS.logoLightSize !== size) {
      const c = document.createElement('canvas');
      c.width = c.height = Math.ceil(size * 2);
      const g = c.getContext('2d');
      g.drawImage(ASSETS.logo, 0, 0, c.width, c.height);
      g.globalCompositeOperation = 'source-in';
      g.fillStyle = '#ffffff'; g.fillRect(0, 0, c.width, c.height);
      ASSETS.logoLight = c; ASSETS.logoLightSize = size;
    }
    // Logo officiel (dégradé vert/or) avec cerclage discret
    ctx.drawImage(ASSETS.logo, x, y, size, size);
    ctx.restore();
    return;
  }
  // secours : carré arrondi + croix
  ctx.save();
  ctx.globalAlpha = alpha;
  const g = ctx.createLinearGradient(x, y, x + size, y + size);
  g.addColorStop(0, '#1a6b4a'); g.addColorStop(0.55, '#0f5132'); g.addColorStop(1, '#6b5a35');
  rr(ctx, x, y, size, size, size * 0.28); ctx.fillStyle = g; ctx.fill();
  const m = size * 0.3, th = size * 0.12;
  ctx.fillStyle = '#fff';
  ctx.fillRect(x + size / 2 - th / 2, y + m, th, size - 2 * m);
  ctx.fillRect(x + m, y + size / 2 - th / 2, size - 2 * m, th);
  ctx.restore();
}

/* ───────────────────────── téléphone ───────────────────────── */
const SCREEN_W = 360, SCREEN_H = 780;

/**
 * Dessine un téléphone et exécute drawScreen(sctx) dans le repère logique 360×780.
 * opts: {rot, scale, alpha, shadow, glow, island:true}
 */
function phone(ctx, cx, cy, scale, drawScreen, opts = {}) {
  const { rot = 0, alpha = 1, shadow = 1, glow = 0, screenAlpha = 1, bezel = 14, radius = 54 } = opts;
  const sw = SCREEN_W, sh = SCREEN_H;
  const bw = sw + bezel * 2, bh = sh + bezel * 2;
  ctx.save();
  ctx.globalAlpha = alpha;
  ctx.translate(cx, cy);
  ctx.rotate(rot);
  ctx.scale(scale, scale);

  if (shadow > 0) {
    ctx.save();
    ctx.globalAlpha = alpha * 0.55 * shadow;
    const sg = ctx.createRadialGradient(0, bh * 0.45 + 60, 10, 0, bh * 0.45 + 60, bw * 0.95);
    sg.addColorStop(0, 'rgba(0,0,0,0.55)'); sg.addColorStop(1, 'rgba(0,0,0,0)');
    ctx.fillStyle = sg;
    ctx.fillRect(-bw, -bh * 0.2, bw * 2, bh * 1.4);
    ctx.restore();
  }
  if (glow > 0) {
    ctx.save();
    ctx.globalAlpha = alpha * glow;
    const gg = ctx.createRadialGradient(0, 0, bw * 0.3, 0, 0, bw * 0.9);
    gg.addColorStop(0, 'rgba(46,209,134,0.35)'); gg.addColorStop(1, 'rgba(46,209,134,0)');
    ctx.fillStyle = gg; ctx.fillRect(-bw, -bh, bw * 2, bh * 2);
    ctx.restore();
  }

  // corps
  const bg = ctx.createLinearGradient(-bw / 2, -bh / 2, bw / 2, bh / 2);
  bg.addColorStop(0, '#2A2F2D'); bg.addColorStop(0.5, '#0B0F0E'); bg.addColorStop(1, '#1C2220');
  rr(ctx, -bw / 2, -bh / 2, bw, bh, radius + bezel); ctx.fillStyle = bg; ctx.fill();
  // arête claire (highlight)
  rr(ctx, -bw / 2 + 1, -bh / 2 + 1, bw - 2, bh - 2, radius + bezel - 1);
  ctx.strokeStyle = 'rgba(255,255,255,0.12)'; ctx.lineWidth = 2; ctx.stroke();
  // boutons latéraux
  ctx.fillStyle = '#1A1F1D';
  rr(ctx, bw / 2 + 1, -bh / 2 + 190, 5, 70, 3); ctx.fill();
  rr(ctx, -bw / 2 - 6, -bh / 2 + 160, 5, 50, 3); ctx.fill();
  rr(ctx, -bw / 2 - 6, -bh / 2 + 225, 5, 90, 3); ctx.fill();

  // écran
  ctx.save();
  rr(ctx, -sw / 2, -sh / 2, sw, sh, radius); ctx.clip();
  ctx.globalAlpha = alpha * screenAlpha;
  ctx.translate(-sw / 2, -sh / 2);
  drawScreen(ctx, sw, sh);
  ctx.restore();

  // île dynamique
  ctx.fillStyle = '#050807';
  rr(ctx, -46, -sh / 2 + 14, 92, 26, 13); ctx.fill();
  ctx.fillStyle = 'rgba(70,70,70,0.9)';
  ctx.beginPath(); ctx.arc(24, -sh / 2 + 27, 5, 0, Math.PI * 2); ctx.fill();
  ctx.restore();
}

/* ───────────────────────── mini UI (repère 360×780) ───────────────────────── */
function uiStatus(ctx, time = '23:47') {
  ctx.fillStyle = PAL.uiInk;
  ctx.font = font(600, 14, UI); ctx.textBaseline = 'middle';
  ctx.textAlign = 'left'; ctx.fillText(time, 28, 34);
  // batterie
  rr(ctx, SCREEN_W - 54, 26, 22, 11, 3); ctx.strokeStyle = PAL.uiInk; ctx.lineWidth = 1.5; ctx.stroke();
  ctx.fillStyle = PAL.uiInk; rr(ctx, SCREEN_W - 52, 28, 14, 7, 1.5); ctx.fill();
  rr(ctx, SCREEN_W - 31, 29, 2.5, 5, 1); ctx.fill();
  // signal (barres)
  for (let i = 0; i < 4; i++) { rr(ctx, SCREEN_W - 92 + i * 7, 37 - (i + 1) * 2.4, 5, (i + 1) * 2.4, 1); ctx.fill(); }
  ctx.textAlign = 'left';
}

function uiHeader(ctx, title, opts = {}) {
  const { alpha = 1, back = false, badge = null } = opts;
  ctx.save();
  ctx.globalAlpha = alpha;
  logoMark(ctx, 22, 60, 30, alpha);
  ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 17, DISPLAY); ctx.textBaseline = 'middle';
  ctx.fillText('MediTike', 60, 76);
  if (title) {
    ctx.fillStyle = PAL.uiInk; ctx.font = font(700, 24, DISPLAY);
    ctx.fillText(title, 22, 120);
  }
  if (badge) pill(ctx, badge, SCREEN_W - 22 - measure(ctx, badge) - 40, 76, { size: 12, h: 26, color: PAL.emDeep, bg: 'rgba(31,163,108,0.12)', weight: 700, dot: 4 });
  ctx.restore();
}

function uiTabs(ctx, active, alpha = 1) {
  const tabs = ['Recherche', 'Garde', 'Demandes'];
  ctx.save();
  ctx.globalAlpha = alpha;
  const y = SCREEN_H - 66;
  ctx.fillStyle = '#FFFFFF';
  ctx.fillRect(0, y, SCREEN_W, 66);
  ctx.fillStyle = PAL.uiLine; ctx.fillRect(0, y, SCREEN_W, 1);
  const iw = SCREEN_W / 3;
  tabs.forEach((t, i) => {
    const on = i === active;
    const x = iw * i + iw / 2;
    ctx.strokeStyle = on ? PAL.emDeep : PAL.uiDim; ctx.lineWidth = 2.2; ctx.lineCap = 'round'; ctx.lineJoin = 'round';
    // icônes simples
    ctx.beginPath();
    if (i === 0) { ctx.arc(x - 2, y + 22, 7, 0, Math.PI * 2); ctx.moveTo(x + 3, y + 27); ctx.lineTo(x + 9, y + 33); }
    if (i === 1) { ctx.moveTo(x, y + 32); ctx.quadraticCurveTo(x - 10, y + 22, x, y + 12); ctx.quadraticCurveTo(x + 10, y + 22, x, y + 32); }
    if (i === 2) { rr(ctx, x - 9, y + 13, 18, 18, 4); }
    ctx.stroke();
    ctx.fillStyle = on ? PAL.emDeep : PAL.uiDim; ctx.font = font(600, 11, UI); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
    ctx.fillText(t, x, y + 48);
  });
  ctx.restore();
}

function uiSearchBar(ctx, x, y, w, h, text, caret, focused, p = 1) {
  ctx.save();
  ctx.globalAlpha = p;
  rr(ctx, x, y, w, h, h / 2);
  ctx.fillStyle = '#FFFFFF'; ctx.fill();
  ctx.strokeStyle = focused ? PAL.emDeep : PAL.uiLine; ctx.lineWidth = focused ? 2 : 1.5; ctx.stroke();
  // loupe
  ctx.strokeStyle = PAL.uiDim; ctx.lineWidth = 2; ctx.beginPath(); ctx.arc(x + 26, y + h / 2 - 2, 7, 0, Math.PI * 2); ctx.stroke();
  ctx.beginPath(); ctx.moveTo(x + 31, y + h / 2 + 3); ctx.lineTo(x + 36, y + h / 2 + 8); ctx.stroke();
  ctx.font = font(500, 15, UI); ctx.fillStyle = text ? PAL.uiInk : PAL.uiDim; ctx.textBaseline = 'middle'; ctx.textAlign = 'left';
  ctx.fillText(text || 'Nom, principe actif, marque…', x + 48, y + h / 2 + 1);
  if (focused && text && caret) { const tw = measure(ctx, text); ctx.fillStyle = PAL.emDeep; ctx.fillRect(x + 48 + tw + 1, y + h / 2 - 11, 2, 22); }
  ctx.restore();
}

function uiCard(ctx, x, y, w, h, p, draw) {
  if (p <= 0) return;
  const e = easeOutBack(p, 0.9);
  ctx.save();
  ctx.globalAlpha = clamp(p * 1.5);
  ctx.translate(0, (1 - e) * 30);
  rr(ctx, x, y, w, h, 16);
  ctx.fillStyle = '#FFFFFF'; ctx.fill();
  ctx.strokeStyle = PAL.uiLine; ctx.lineWidth = 1.2; ctx.stroke();
  // Le contenu est dessiné en coordonnées relatives à la colonne de la carte
  // (x = 0 ⇒ bord gauche de la carte) : évite de rogner les 1ʳᵉˢ lettres.
  ctx.save(); rr(ctx, x, y, w, h, 16); ctx.clip(); ctx.translate(x, 0); draw(); ctx.restore();
  ctx.restore();
}

function uiButton(ctx, x, y, w, h, label, p, opts = {}) {
  const { bg = PAL.emDeep, color = '#fff', icon = 'send', pressed = 0 } = opts;
  if (p <= 0) return;
  const e = easeOutBack(p);
  ctx.save();
  ctx.globalAlpha = clamp(p * 1.5);
  const s = 1 - 0.04 * pressed;
  ctx.translate(x + w / 2, y + h / 2); ctx.scale(s, s); ctx.translate(-(x + w / 2), -(y + h / 2));
  rr(ctx, x, y, w, h, h / 2);
  ctx.shadowColor = 'rgba(31,163,108,0.35)'; ctx.shadowBlur = 18; ctx.shadowOffsetY = 6;
  ctx.fillStyle = bg; ctx.fill();
  ctx.shadowColor = 'transparent';
  ctx.fillStyle = color; ctx.font = font(700, 15, UI); ctx.textBaseline = 'middle';
  const tw = measure(ctx, label);
  const ix = x + w / 2 - tw / 2 - 14;
  // icône
  ctx.strokeStyle = color; ctx.lineWidth = 1.8; ctx.lineCap = 'round'; ctx.lineJoin = 'round';
  if (icon === 'send') { ctx.beginPath(); ctx.moveTo(ix, y + h / 2 - 7); ctx.lineTo(ix + 10, y + h / 2); ctx.lineTo(ix, y + h / 2 + 7); ctx.lineTo(ix + 2, y + h / 2); ctx.closePath(); ctx.stroke(); }
  if (icon === 'call') { ctx.beginPath(); ctx.arc(ix + 5, y + h / 2, 6, 0, Math.PI * 2); ctx.stroke(); }
  ctx.textAlign = 'left';
  ctx.fillText(label, x + w / 2 - tw / 2 + 8, y + h / 2 + 1);
  ctx.restore();
}

/* ───────────────────────── curseur ───────────────────────── */
// position: {x,y} dans le repère courant ; click: 0..1 (pulse), pressed: 0..1
function cursor(ctx, x, y, click = 0, pressed = 0, alpha = 1) {
  ctx.save();
  ctx.globalAlpha = alpha;
  const s = 1 - 0.12 * pressed;
  if (click > 0) {
    ctx.strokeStyle = `rgba(255,255,255,${(1 - click) * 0.8})`;
    ctx.lineWidth = 3;
    ctx.beginPath(); ctx.arc(x, y, 12 + click * 34, 0, Math.PI * 2); ctx.stroke();
  }
  ctx.translate(x, y); ctx.scale(s, s);
  ctx.fillStyle = 'rgba(0,0,0,0.25)';
  ctx.beginPath(); ctx.moveTo(3, 6); ctx.lineTo(3, 36); ctx.lineTo(11, 28); ctx.lineTo(17, 40); ctx.lineTo(22, 37); ctx.lineTo(16, 26); ctx.lineTo(27, 25); ctx.closePath(); ctx.fill();
  ctx.fillStyle = '#FFFFFF'; ctx.strokeStyle = '#0E2A1E'; ctx.lineWidth = 2; ctx.lineJoin = 'round';
  ctx.beginPath(); ctx.moveTo(0, 0); ctx.lineTo(0, 30); ctx.lineTo(8, 22); ctx.lineTo(14, 34); ctx.lineTo(19, 31); ctx.lineTo(13, 20); ctx.lineTo(24, 19); ctx.closePath(); ctx.fill(); ctx.stroke();
  ctx.restore();
}

// Trajectoire : arc de Bézier quadratique de a à b.
function bezierPoint(a, c, b, p) {
  const u = 1 - p;
  return { x: u * u * a.x + 2 * u * p * c.x + p * p * b.x, y: u * u * a.y + 2 * u * p * c.y + p * p * b.y };
}

/* ───────────────────────── effets ───────────────────────── */
function flash(ctx, alpha, color = '255,255,255') {
  if (alpha <= 0) return;
  ctx.save(); ctx.globalAlpha = clamp(alpha);
  ctx.fillStyle = `rgba(${color},1)`; ctx.fillRect(0, 0, W, H); ctx.restore();
}

function streaks(ctx, cx, cy, p, n = 14, color = '46,209,134') {
  if (p <= 0 || p >= 1) return;
  const rnd = mulberry32(42);
  ctx.save();
  ctx.globalCompositeOperation = 'lighter';
  for (let i = 0; i < n; i++) {
    const a = rnd() * Math.PI * 2;
    const len = 200 + rnd() * 400;
    const e = easeOutCubic(p);
    const x0 = cx + Math.cos(a) * (120 + e * 500);
    const y0 = cy + Math.sin(a) * (120 + e * 500);
    const x1 = cx + Math.cos(a) * (120 + e * 500 + len * (1 - p));
    const y1 = cy + Math.sin(a) * (120 + e * 500 + len * (1 - p));
    ctx.strokeStyle = `rgba(${color},${(1 - p) * 0.5})`; ctx.lineWidth = 2 + rnd() * 3; ctx.lineCap = 'round';
    ctx.beginPath(); ctx.moveTo(x0, y0); ctx.lineTo(x1, y1); ctx.stroke();
  }
  ctx.restore();
}

// Compteur animé (tick up) formaté.
function countUp(p, to, fmt = v => Math.round(v)) { return fmt(to * easeOutCubic(clamp(p))); }

function wipeIn(ctx, draw, p, dir = 'up', size = W) {
  ctx.save();
  ctx.beginPath();
  const e = easeInOutCubic(p);
  if (dir === 'up') ctx.rect(0, H * (1 - e), W, H * e);
  if (dir === 'down') ctx.rect(0, 0, W, H * e);
  if (dir === 'left') ctx.rect(0, 0, W * e, H);
  if (dir === 'right') ctx.rect(W * (1 - e), 0, W * e, H);
  ctx.clip();
  draw();
  ctx.restore();
}
