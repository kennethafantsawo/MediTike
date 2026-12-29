/* MediTike — affiches réseaux sociaux (1080×1350). Réutilise le système visuel du film
   (lib.js : primitives, téléphone, logo ; scenes_b.js : écrans UI du produit). */
'use strict';

const PW_ = 1080, PH_ = 1350;

const AUR_EM = { x: 0.3, y: 0.75, r: 0.7, c: 'rgba(31,163,108,0.55)', a: 1, sp: 0, ph: 0, rx: 0, ry: 0 };
const AUR_EM2 = { x: 0.8, y: 0.25, r: 0.55, c: 'rgba(46,209,134,0.35)', a: 1, sp: 0, ph: 2, rx: 0, ry: 0 };
const AUR_GOLD = { x: 0.2, y: 0.15, r: 0.5, c: 'rgba(217,185,115,0.35)', a: 1, sp: 0, ph: 4, rx: 0, ry: 0 };
const AUR_TEAL = { x: 0.7, y: 0.8, r: 0.6, c: 'rgba(40,120,130,0.35)', a: 1, sp: 0, ph: 1, rx: 0, ry: 0 };
const MOODS_ = {
  brand: { top: '#05170F', bottom: '#0C3B28', aurora: [AUR_EM, AUR_GOLD, AUR_EM2], auroraAlpha: 0.9, vignette: 0.5 },
  dark:  { top: '#04120C', bottom: '#0A2A1D', aurora: [AUR_EM, AUR_TEAL], auroraAlpha: 0.6, vignette: 0.62 },
  night: { top: '#020906', bottom: '#061811', aurora: [AUR_TEAL], auroraAlpha: 0.45, vignette: 0.7 },
  gold:  { top: '#0B1A12', bottom: '#2A2412', aurora: [AUR_GOLD, AUR_EM], auroraAlpha: 0.9, vignette: 0.55 },
  teal:  { top: '#040E0A', bottom: '#0C2F30', aurora: [AUR_TEAL, AUR_EM], auroraAlpha: 0.7, vignette: 0.6 },
};

/* ── éléments communs ── */
function pBase(ctx, mood = 'brand') { ctx.setTransform(1, 0, 0, 1, 0, 0); background(ctx, 0, MOODS_[mood]); }
function pFooter(ctx, opts = {}) {
  const { y = 1272, text = 'medi-tike.vercel.app', right = true } = opts;
  logoMark(ctx, 90, y - 38, 44);
  ctx.save();
  ctx.fillStyle = PAL.ink; ctx.font = font(700, 26, DISPLAY); ctx.textBaseline = 'middle'; ctx.textAlign = 'left';
  ctx.fillText('MediTike', 148, y - 16);
  ctx.fillStyle = PAL.dim; ctx.font = font(500, 17, UI);
  ctx.fillText('La santé, au bon endroit.', 148, y + 14);
  if (right) { ctx.textAlign = 'right'; ctx.fillStyle = PAL.gold; ctx.font = font(600, 24, UI); ctx.fillText(text, 990, y - 4); }
  ctx.restore();
  ctx.save(); ctx.fillStyle = 'rgba(255,255,255,0.08)'; ctx.fillRect(90, y - 70, 900, 2); ctx.restore();
}
function pKicker(ctx, text, x = 90, y = 150, color = PAL.em) {
  ctx.save(); ctx.beginPath(); ctx.arc(x + 7, y - 8, 6, 0, Math.PI * 2); ctx.fillStyle = color; ctx.fill(); ctx.restore();
  kicker(ctx, text, x + 22, y, { size: 22, color, tracking: 4, weight: 700 });
}
function pText(ctx, text, x, y, size, opts = {}) { return kinetic(ctx, text, x, y, size, { p: 1, stagger: 0, rise: 0, ...opts }); }
function wrap(ctx, text, maxW, size, weight = 700, family = DISPLAY) {
  ctx.save(); ctx.font = font(weight, size, family);
  const words = text.split(' '); const lines = []; let cur = '';
  for (const w of words) { const test = cur ? `${cur} ${w}` : w; if (measure(ctx, test) > maxW && cur) { lines.push(cur); cur = w; } else cur = test; }
  if (cur) lines.push(cur);
  ctx.restore(); return lines;
}
function pBlock(ctx, text, x, y, maxW, size, opts = {}) { // plusieurs lignes, renvoie la nouvelle y
  const lines = wrap(ctx, text, maxW, size, opts.weight ?? 700, opts.family ?? DISPLAY);
  for (const l of lines) { pText(ctx, l, x, y, size, opts); y += size * 1.28 + (opts.gap ?? 8); }
  return y;
}

/* ── gabarits ── */
function layoutStatement(ctx, p) {
  pBase(ctx, p.mood || 'brand');
  pKicker(ctx, p.kicker, 90, 150, p.kickerColor);
  if (p.big) { ctx.save(); ctx.globalAlpha = 0.07; ctx.fillStyle = PAL.gold; ctx.font = font(700, 440, DISPLAY); ctx.textAlign = 'right'; ctx.textBaseline = 'alphabetic'; ctx.fillText(p.big, 1010, 1190); ctx.restore(); }
  const size = p.size || 100;
  let y = 320;
  for (const l of p.lines) {
    ctx.save(); ctx.font = font(700, size, DISPLAY); const w = measure(ctx, l); ctx.restore();
    const fs_ = Math.min(size, size * 900 / Math.max(1, w)); // jamais au-delà de 900 px
    pText(ctx, l, 90, y, fs_, { accent: p.accent, accentColor: PAL.gold }); y += fs_ * 1.2 + 14;
  }
  if (p.sub) pBlock(ctx, p.sub, 92, Math.min(y + 50, 980), 880, 36, { color: PAL.dim, weight: 500, family: UI, gap: 10 });
  pFooter(ctx);
}

function layoutPhone(ctx, p) {
  pBase(ctx, p.mood || 'brand');
  pKicker(ctx, p.kicker, 90, 150);
  if (p.side === 'left') {
    let y = pBlock(ctx, p.title, 90, 250, 420, 54, { accent: p.accent, gap: 12 });
    if (p.sub) pBlock(ctx, p.sub, 90, y + 24, 410, 27, { color: PAL.dim, weight: 500, family: UI, gap: 8 });
    phone(ctx, 800, 780, 1.0, p.screen, { rot: -0.1, glow: 0.5 });
  } else {
    let y = pBlock(ctx, p.title, 90, 250, 900, 64, { accent: p.accent, gap: 12 });
    if (p.sub) y = pBlock(ctx, p.sub, 90, y + 14, 900, 30, { color: PAL.dim, weight: 500, family: UI, gap: 10 });
    const sc = Math.min(0.95, (1190 - y - 20) / 808);
    phone(ctx, 540, y + 30 + 808 * sc / 2, sc, p.screen, { rot: p.rot ?? 0, glow: 0.45 });
  }
  pFooter(ctx);
}

function layoutBig(ctx, p) {
  pBase(ctx, p.mood || 'gold');
  pKicker(ctx, p.kicker, 90, 150);
  ctx.save();
  const grad = ctx.createLinearGradient(0, 300, 0, 720); grad.addColorStop(0, '#F7F1E2'); grad.addColorStop(1, PAL.gold);
  ctx.fillStyle = grad; ctx.font = font(700, 340, DISPLAY); ctx.textBaseline = 'alphabetic'; ctx.textAlign = 'left';
  ctx.fillText(p.big, 90, 650);
  if (p.unit) { ctx.fillStyle = PAL.gold; ctx.font = font(600, 120, DISPLAY); ctx.fillText(p.unit, 90 + measure(ctx, p.big) + 48, 650); }
  ctx.restore();
  let y = pBlock(ctx, p.title, 90, 820, 900, 58, { accent: p.accent });
  if (p.sub) pBlock(ctx, p.sub, 90, y + 30, 880, 32, { color: PAL.dim, weight: 500, family: UI, gap: 10 });
  pFooter(ctx);
}

function layoutSteps(ctx, p) {
  pBase(ctx, p.mood || 'brand');
  pKicker(ctx, p.kicker, 90, 150);
  pText(ctx, p.title, 90, 270, 76);
  let y = 370; const gap = (1120 - y) / p.steps.length;
  p.steps.forEach((s, i) => {
    ctx.save(); ctx.beginPath(); ctx.arc(130, y + 14, 40, 0, Math.PI * 2); ctx.fillStyle = 'rgba(46,209,134,0.12)'; ctx.fill();
    ctx.strokeStyle = PAL.em; ctx.lineWidth = 3; ctx.stroke();
    ctx.fillStyle = PAL.gold; ctx.font = font(700, 34, DISPLAY); ctx.textAlign = 'center'; ctx.textBaseline = 'middle'; ctx.fillText(String(i + 1), 130, y + 16); ctx.restore();
    pText(ctx, s[0], 200, y + 12, 40);
    pBlock(ctx, s[1], 200, y + 56, 760, 26, { color: PAL.dim, weight: 500, family: UI, gap: 6 });
    if (i < p.steps.length - 1) { ctx.save(); ctx.fillStyle = 'rgba(255,255,255,0.08)'; ctx.fillRect(200, y + gap - 36, 770, 2); ctx.restore(); }
    y += gap;
  });
  pFooter(ctx);
}

function layoutCta(ctx, p) {
  pBase(ctx, p.mood || 'brand');
  const ls = 150;
  ctx.save(); ctx.globalCompositeOperation = 'lighter';
  const g = ctx.createRadialGradient(540, 360, 20, 540, 360, 480);
  g.addColorStop(0, 'rgba(46,209,134,0.32)'); g.addColorStop(1, 'rgba(46,209,134,0)');
  ctx.fillStyle = g; ctx.fillRect(0, 0, PW_, 820); ctx.restore();
  logoMark(ctx, 540 - ls / 2, 180 - ls / 2, ls, 1, 0.6);
  const grad = ctx.createLinearGradient(0, 320, 0, 440);
  grad.addColorStop(0, '#F7F1E2'); grad.addColorStop(0.6, PAL.gold); grad.addColorStop(1, PAL.goldDeep);
  letters(ctx, 'MediTike', 540, 400, 92, { p: 1, color: grad, align: 'center' });
  kicker(ctx, 'SANTÉ AU TOGO', 540, 446, { size: 19, color: PAL.dim, align: 'center', tracking: 6 });
  let y = pBlock(ctx, p.title, 540, 540, 880, 54, { align: 'center', accent: p.accent, gap: 6 });
  if (p.sub) y = pBlock(ctx, p.sub, 540, y + 16, 780, 28, { align: 'center', color: PAL.dim, weight: 500, family: UI, gap: 6 });
  const by = Math.max(y + 56, 860);
  ctx.save(); ctx.translate(540, by);
  rr(ctx, -250, -36, 500, 72, 36); ctx.fillStyle = PAL.emDeep; ctx.fill();
  ctx.fillStyle = '#fff'; ctx.font = font(700, 26, UI); ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
  ctx.fillText('Télécharger l’application', 0, 2); ctx.restore();
  pFooter(ctx, { y: 1272 });
}

function layoutShield(ctx, p) {
  pBase(ctx, p.mood || 'dark');
  const cx = 760, cy = 760;
  ctx.save(); ctx.lineCap = 'round'; ctx.lineJoin = 'round';
  ctx.strokeStyle = 'rgba(255,255,255,0.05)'; ctx.lineWidth = 28; polyPath(ctx, shieldPoints(), cx, cy, 1);
  const g = ctx.createLinearGradient(cx - 170, cy - 200, cx + 170, cy + 230);
  g.addColorStop(0, PAL.gold); g.addColorStop(0.6, PAL.em); g.addColorStop(1, PAL.emDeep);
  ctx.strokeStyle = g; ctx.lineWidth = 7; polyPath(ctx, shieldPoints(), cx, cy, 1); ctx.restore();
  ctx.save(); ctx.globalAlpha = 0.1; ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.moveTo(cx, cy - 200);
  shieldPoints().forEach(pt => ctx.lineTo(cx + pt[0], cy + pt[1])); ctx.closePath(); ctx.fill(); ctx.restore();
  ctx.save(); ctx.translate(cx, cy + 10); ctx.fillStyle = 'rgba(255,255,255,0.06)'; ctx.beginPath(); ctx.arc(0, 0, 130, 0, Math.PI * 2); ctx.fill();
  ctx.strokeStyle = PAL.ink; ctx.lineWidth = 11; ctx.lineCap = 'round'; ctx.beginPath(); ctx.arc(0, -26, 40, Math.PI, 0); ctx.stroke();
  rr(ctx, -56, -26, 112, 94, 20); ctx.fillStyle = PAL.ink; ctx.fill();
  ctx.fillStyle = PAL.emDeep; ctx.beginPath(); ctx.arc(0, 16, 11, 0, Math.PI * 2); ctx.fill(); ctx.fillRect(-5, 20, 10, 26); ctx.restore();
  pKicker(ctx, p.kicker, 90, 150, PAL.gold);
  let y = pBlock(ctx, p.title, 90, 290, 540, 64, { accent: p.accent, gap: 14 });
  if (p.sub) pBlock(ctx, p.sub, 90, y + 24, 540, 29, { color: PAL.dim, weight: 500, family: UI, gap: 10 });
  pFooter(ctx);
}

function layoutLineup(ctx, p) {
  pBase(ctx, p.mood || 'brand');
  pKicker(ctx, p.kicker, 90, 150);
  let y = pBlock(ctx, p.title, 90, 260, 900, 70, { accent: p.accent, gap: 10 });
  if (p.sub) pBlock(ctx, p.sub, 90, y + 6, 900, 29, { color: PAL.dim, weight: 500, family: UI, gap: 8 });
  const sc = 0.6, y0 = 870;
  phone(ctx, 250, y0 + 30, sc, (s) => drawDutyScreen(s, 6), { rot: -0.08, shadow: 0.6 });
  phone(ctx, 830, y0 + 30, sc, (s) => drawAnswersScreen(s, 9, true), { rot: 0.08, shadow: 0.6 });
  phone(ctx, 540, y0 - 10, sc + 0.06, (s) => drawSearchScreen(s, 12.6), { rot: 0, shadow: 0.9, glow: 0.4 });
  [['TEMPS RÉEL', 250, 1165], ['MESSAGE DIRECT', 830, 1165], ['PRIX EN FCFA', 540, 1175]].forEach(([txt, x, yy]) => {
    ctx.save(); ctx.translate(x, yy);
    pill(ctx, txt, -90, 0, { size: 15, h: 38, weight: 700, color: PAL.ink, bg: 'rgba(255,255,255,0.08)', border: 'rgba(255,255,255,0.14)', dot: true, padX: 20 });
    ctx.restore();
  });
  pFooter(ctx, { y: 1280 });
}

const SCR = {
  search: (s) => drawSearchScreen(s, 12.6),
  typing: (s) => drawSearchScreen(s, 2.0),
  duty: (s) => drawDutyScreen(s, 6),
  request: (s) => drawRequestScreen(s, 3.2),
  sent: (s) => drawSentScreen(s, 6.5),
  answers: (s) => drawAnswersScreen(s, 9, true),
};

const POSTERS = [
  { slug: '01-nuit-a-lome', layout: 'statement', mood: 'night', kicker: 'LOMÉ · TOGO', lines: ['23:47.', 'Votre enfant', 'a de la fièvre.'], accent: 'fièvre.', sub: 'La pharmacie du quartier est fermée. La nuit, chaque minute compte.', big: '23:47' },
  { slug: '02-ou-trouver', layout: 'statement', mood: 'dark', kicker: 'LE PROBLÈME', lines: ['Où trouver un', 'médicament', 'à cette heure-ci ?'], accent: 'médicament', sub: 'Nuit, week-end, garde : savoir quelle officine est ouverte et a votre traitement change tout.' },
  { slug: '03-med-itike', layout: 'cta', title: 'La santé, au bon endroit.', sub: 'La plateforme togolaise des pharmacies de garde : trouvez, demandez, repartez avec votre traitement.' },
  { slug: '04-recherche-prix', layout: 'phone', kicker: 'RECHERCHE', title: 'Votre médicament, son prix exact en FCFA.', sub: 'Les officines partenaires, leurs disponibilités, leurs prix — en un écran.', screen: SCR.search, side: 'left' },
  { slug: '05-recherche-simple', layout: 'phone', kicker: 'RECHERCHE', title: 'Nom, principe actif ou marque : tapez, on trouve.', screen: SCR.typing },
  { slug: '06-garde-temps-reel', layout: 'phone', kicker: 'PHARMACIES DE GARDE', title: 'La pharmacie de garde ce soir ? Elle est là.', sub: 'En temps réel : localisée, avec son téléphone — la liste officielle du tour de garde.', screen: SCR.duty, side: 'left' },
  { slug: '07-garde-liste', layout: 'phone', kicker: 'PHARMACIES DE GARDE', title: 'Le tour de garde de la semaine, sans appel, sans détour.', screen: SCR.duty },
  { slug: '08-une-demande', layout: 'phone', kicker: 'DEMANDE', title: 'Introuvable ? Une seule demande suffit.', sub: 'Médicament, ordonnance en photo, envoyés aux pharmacies de garde autour de vous.', screen: SCR.request, side: 'left' },
  { slug: '09-notifies', layout: 'phone', kicker: 'NOTIFICATIONS', title: 'Tous les pharmaciens partenaires sont notifiés.', sub: 'En quelques minutes, ils savent ce que vous cherchez.', screen: SCR.sent },
  { slug: '10-reponses', layout: 'phone', kicker: 'RÉPONSES', title: 'Ils répondent en quelques minutes.', sub: 'Avec leur prix. Vous choisissez l’officine qui vous convient : prix, distance, garde.', screen: SCR.answers, side: 'left' },
  { slug: '11-whatsapp', layout: 'phone', kicker: 'CONTACT DIRECT', title: 'Vous appelez, ou vous écrivez sur WhatsApp.', accent: 'WhatsApp.', sub: 'Un clic sur la réponse de la pharmacie, et la conversation commence.', screen: SCR.answers },
  { slug: '12-trois-etapes', layout: 'lineup', kicker: '3 ÉTAPES · 30 SECONDES', title: 'Et vous repartez avec votre traitement.', accent: 'traitement.', sub: 'Recherchez, demandez, contactez : sans perte de temps ni détours inutiles.' },
  { slug: '13-donnees', layout: 'shield', kicker: 'CONFIANCE', title: 'Vos données restent les vôtres.', accent: 'vôtres.', sub: 'Prescriptions protégées, sécurisées, effacées après 72 heures. Aucune revente, aucune publicité ciblée.' },
  { slug: '14-72h', layout: 'big', kicker: 'VOS ORDONNANCES', big: '72', unit: 'h', title: 'Protégées, puis effacées automatiquement.', sub: 'Les photos d’ordonnance ne restent pas : elles disparaissent du serveur au bout de trois jours.' },
  { slug: '15-30s', layout: 'big', kicker: 'LE TEMPS D’UNE DEMANDE', big: '30', unit: 's', title: 'Trois étapes, sans détour.', sub: 'Recherchez votre médicament, lancez la demande, appelez ou écrivez sur WhatsApp.' },
  { slug: '16-comment-ca-marche', layout: 'steps', kicker: 'COMMENT ÇA MARCHE', title: 'Trois étapes, c’est tout.', steps: [
    ['Recherchez votre médicament', 'Nom, principe actif ou marque : les stocks et prix des officines partenaires s’affichent en FCFA.'],
    ['Lancez une demande si besoin', 'Médicament introuvable ? Une demande et tous les pharmaciens partenaires sont notifiés.'],
    ['Contactez la pharmacie', 'Un clic sur WhatsApp ou Appeler : vous joignez l’officine qui a votre traitement.'],
  ] },
  { slug: '17-telecharger', layout: 'cta', title: 'MediTike dans votre poche.', sub: 'Application Android et web mobile : les pharmacies de garde, où que vous soyez au Togo.' },
  { slug: '18-inscription', layout: 'cta', mood: 'teal', title: 'Inscrivez-vous gratuitement.', sub: 'Envoyez votre première demande en 30 secondes : sans carte, sans engagement.' },
  { slug: '19-n1-togo', layout: 'statement', kicker: 'LE RÉFÉRENCEMENT', lines: ['N°1 au Togo,', 'les pharmacies de garde', 'en temps réel.'], sub: 'La liste officielle des tours de garde, localisée et mise à jour — là où les gens cherchent.', big: 'N°1' },
  { slug: '20-pharmaciens', layout: 'statement', mood: 'gold', kicker: 'PHARMACIENS', lines: ['Rejoignez le réseau', 'MediTike.'], accent: 'réseau', sub: 'Recevez les demandes des patients proches de vous, répondez en quelques minutes, écoulez ce que vous avez en stock. Devenez pharmacie partenaire : kennethafantsawo@gmail.com' },
  { slug: '21-sans-detour', layout: 'statement', mood: 'dark', kicker: 'PROMESSE', lines: ['Sans perte de temps.', 'Sans détour inutile.'], sub: 'Le bon médicament, à la pharmacie qui l’a vraiment — c’est tout MediTike.' },
  { slug: '22-produits', layout: 'statement', kicker: 'RECHERCHE', lines: ['Amoxicilline, Paracétamol,', 'Artéméther… trouvez', 'où c’est disponible.'], sub: 'Le principe actif, la marque ou le nom : la recherche comprend tout.' },
  { slug: '23-nuits', layout: 'statement', mood: 'night', kicker: 'POUR LES FAMILLES', lines: ['Pour les nuits où', 'chaque minute compte.'], accent: 'minute', sub: 'MediTike — la santé, au bon endroit.' },
  { slug: '24-lome', layout: 'statement', mood: 'teal', kicker: 'CONÇU À LOMÉ', lines: ['Fait au Togo,', 'pour le Togo.'], sub: 'Prix en FCFA · pharmacies de garde · WhatsApp · application Android et web.' },
  { slug: '25-ordonnance', layout: 'phone', kicker: 'ORDONNANCE EN PHOTO', title: 'Joignez votre ordonnance.', sub: 'Protégée, effacée après 72 h. Une photo suffit pour que le pharmacien prépare votre traitement.', screen: SCR.request, side: 'left', mood: 'teal' },
];

const LAYOUTS = { statement: layoutStatement, phone: layoutPhone, big: layoutBig, steps: layoutSteps, cta: layoutCta, shield: layoutShield, lineup: layoutLineup };

window.drawPoster = function (i) {
  const canvas = document.getElementById('poster');
  canvas.width = PW_; canvas.height = PH_;
  const ctx = canvas.getContext('2d');
  const p = POSTERS[i];
  LAYOUTS[p.layout](ctx, p);
  grain(ctx, 11 + i);
  return true;
};
window.POSTERS = POSTERS;
