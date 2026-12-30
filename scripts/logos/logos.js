/* MediTike — 5 propositions de logo (SVG générés). Palette de marque : verts #1a6b4a/#0f5132/#6b5a35,
   or #d9b973/#b89968, crème #f5f0e4, émeraude #2ed184/#1fa36c. */
'use strict';

const C = { g1: '#2ed184', g2: '#1a6b4a', g3: '#0f5132', g4: '#6b5a35', gold1: '#d9b973', gold2: '#b89968', gold3: '#8a6f42', cream: '#f5f0e4', deep: '#0c3b28' };

// Dégradés communs (tuile verte + or)
const defs = (k, a, b, c) => `<defs>
  <linearGradient id="lg${k}" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="${a}"/><stop offset="0.55" stop-color="${b}"/><stop offset="1" stop-color="${c}"/></linearGradient>
  <linearGradient id="lg${k}g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${C.gold1}"/><stop offset="1" stop-color="${C.gold3}"/></linearGradient>
</defs>`;

const tile = (k, rx = 220) => `<rect x="40" y="40" width="944" height="944" rx="${rx}" fill="url(#lg${k})"/>
<rect x="56" y="56" width="912" height="912" rx="${rx - 14}" fill="none" stroke="rgba(255,255,255,0.16)" stroke-width="6"/>`;

const monoFill = (mono, paint) => (mono ? C.cream : paint);

/* ── 1 · L'ÉPINGLE — croix de pharmacie devenue épingle de localisation ── */
const iconEpingle = (mono) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">${mono ? '' : defs('e', C.g1, C.g2, C.g3)}
<path d="M512 72 C330 72 190 212 190 392 C190 540 310 650 512 952 C714 650 834 540 834 392 C834 212 694 72 512 72 Z" fill="${monoFill(mono, 'url(#lge)')}"/>
<path d="M400 150 C310 190 250 280 236 392" fill="none" stroke="rgba(255,255,255,0.26)" stroke-width="14" stroke-linecap="round"/>
<path d="M466 238 h92 v110 h110 v92 h-110 v110 h-92 v-110 h-110 v-92 h110 z" fill="${monoFill(mono, C.cream)}"/>
<circle cx="512" cy="900" r="30" fill="${monoFill(mono, 'url(#lgeg)')}"/>
</svg>`;

/* ── 2 · LE MORTIER — symbole de la pharmacie, tuile verte/or d'origine ── */
const iconMortier = (mono) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">${mono ? '' : defs('m', C.g2, C.g3, C.g4)}${mono ? '' : tile('m')}
<g transform="translate(512 500)">
<rect x="-60" y="-330" width="120" height="480" rx="60" transform="rotate(-36)" fill="${monoFill(mono, 'url(#lgmg)')}"/>
<path d="M-280 40 H280 C280 220 170 300 0 300 C-170 300 -280 220 -280 40 Z" fill="${monoFill(mono, C.cream)}"/>
<rect x="-300" y="0" width="600" height="60" rx="30" fill="${monoFill(mono, C.cream)}"/>
<rect x="-90" y="312" width="180" height="48" rx="24" fill="${monoFill(mono, C.cream)}"/>
</g>
</svg>`;

/* ── 3 · LA GARDE — bouclier, croissant doré (nuit) et croix ── */
const shield = 'M512 74 C380 134 250 154 140 164 L140 446 C140 666 300 856 512 952 C724 856 884 666 884 446 L884 164 C774 154 644 134 512 74 Z';
const iconGarde = (mono) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">${mono ? '' : defs('g', C.g3, C.g3, '#062015')}<path d="${shield}" fill="${monoFill(mono, 'url(#lgg)')}" stroke="${monoFill(mono, 'url(#lggg)')}" stroke-width="14" stroke-linejoin="round"/>
<path d="M472 330 h80 v120 h120 v80 h-120 v120 h-80 v-120 h-120 v-80 h120 z" fill="${monoFill(mono, C.cream)}"/>
<path d="M746 206 a66 66 0 1 0 0 132 a54 54 0 1 1 0 -132 z" fill="${monoFill(mono, 'url(#lggg)')}"/>
</svg>`;

/* ── 4 · LA RÉPONSE — bulle de conversation portant la croix ── */
const iconReponse = (mono) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">${mono ? '' : defs('r', C.g1, '#1fa36c', C.g2)}
<path d="M250 120 H774 Q870 120 870 216 V604 Q870 700 774 700 H440 L280 890 L306 700 H250 Q154 700 154 604 V216 Q154 120 250 120 Z" fill="${monoFill(mono, 'url(#lgr)')}"/>
<path d="M466 250 h92 v112 h112 v92 h-112 v112 h-92 v-112 h-112 v-92 h112 z" fill="${monoFill(mono, C.cream)}"/>
<circle cx="740" cy="204" r="22" fill="${monoFill(mono, 'url(#lgrg)')}"/>
</svg>`;

/* ── 5 · LE TEMPS RÉEL — croix et anneau orbital doré ── */
const iconOrbite = (mono) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">${mono ? '' : defs('o', C.g3, C.g2, C.deep)}<circle cx="512" cy="512" r="456" fill="${monoFill(mono, 'url(#lgo)')}"/>
<path d="M458 286 h108 v170 h170 v108 h-170 v170 h-108 v-170 h-170 v-108 h170 z" fill="${monoFill(mono, C.cream)}"/>
<g transform="rotate(-25 512 512)"><ellipse cx="512" cy="512" rx="430" ry="176" fill="none" stroke="${monoFill(mono, 'url(#lgog)')}" stroke-width="24" stroke-linecap="round" stroke-dasharray="1500 400"/><circle cx="892" cy="600" r="34" fill="${monoFill(mono, 'url(#lgog)')}"/></g>
</svg>`;

const CONCEPTS = [
  { id: 'epingle', num: 1, name: 'L’ÉPINGLE', sub: 'Croix de pharmacie → épingle de localisation', svg: iconEpingle,
    idea: 'La croix de pharmacie devient une épingle de carte : MediTike situe la santé au bon endroit.',
    why: ['Illustre littéralement la signature « La santé, au bon endroit »', 'Lisible en tout petit (icône d’app, favicon) et en monochrome', 'Le point doré = la pharmacie disponible près de vous'] },
  { id: 'mortier', num: 2, name: 'LE MORTIER', sub: 'Symbole millénaire de la pharmacie, tuile verte et or', svg: iconMortier,
    idea: 'Le mortier et pilon, redessiné en formes simples dans la tuile verte/or du logo actuel.',
    why: ['Ancrage métier et confiance immédiate', 'Continuité avec l’identité existante (même tuile, mêmes verts)', 'Fonctionne en badge, enseigne et papier à en-tête'] },
  { id: 'garde', num: 3, name: 'LA GARDE', sub: 'Bouclier, croissant de nuit et croix', svg: iconGarde,
    idea: 'Un bouclier protège la croix ; le croissant doré raconte la garde de nuit (23 h 47).',
    why: ['Porte les deux promesses : garde de nuit et données protégées (72 h)', 'Différenciant, fort sur fond sombre et en app mobile', 'Silhouette unique reconnaissable sans texte'] },
  { id: 'reponse', num: 4, name: 'LA RÉPONSE', sub: 'Bulle de conversation portant la croix', svg: iconReponse,
    idea: '« Tike » comme le tic de la réponse : la bulle porte la croix, la demande part et la pharmacie répond.',
    why: ['Évoque l’échange (demande, WhatsApp, réponses) au-delà de la pharmacie', 'Moderne et « app-native » : sobre, ronde, animable', 'S’accorde avec un ton plus jeune sur les réseaux'] },
  { id: 'orbite', num: 5, name: 'LE TEMPS RÉEL', sub: 'Croix et anneau orbital doré', svg: iconOrbite,
    idea: 'Une croix traversée d’un anneau orbital doré : la garde en temps réel, 24 h/24 ; le point doré est la pharmacie disponible.',
    why: ['Dynamique : traduit l’actualisation continue des gardes', 'Très reconnaissable en petit et en favicon', 'Se prête bien au motion design (orbite animée)'] },
];

if (typeof window !== 'undefined') { window.CONCEPTS = CONCEPTS; }
if (typeof module !== 'undefined' && module.exports) { module.exports = { CONCEPTS, C }; }
