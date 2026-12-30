#!/usr/bin/env node
/**
 * MediTike — 5 propositions de logo : écrit les SVG (couleur + monochrome), les PNG 1024
 * transparents, la planche comparative (1920 px) puis un ZIP dans download/.
 */
import { createRequire } from 'node:module';
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const require = createRequire(import.meta.url);
const { chromium } = require('/home/z/.npm-global/lib/node_modules/playwright');
const { CONCEPTS } = require('./logos.js');
const HERE = path.dirname(fileURLToPath(import.meta.url));
const SCRIPTS = path.resolve(HERE, '..');
const OUT = path.resolve(SCRIPTS, '..', 'download', 'logos');
const PORT = 8790;

const slug = (c) => `MediTike-logo-${c.num}-${c.id}`;

// ── SVG + PNG ──
fs.mkdirSync(path.join(OUT, 'svg'), { recursive: true });
fs.mkdirSync(path.join(OUT, 'png'), { recursive: true });
for (const c of CONCEPTS) {
  fs.writeFileSync(path.join(OUT, 'svg', `${slug(c)}.svg`), c.svg(false));
  fs.writeFileSync(path.join(OUT, 'svg', `${slug(c)}-mono.svg`), c.svg(true));
}

// ── planche comparative ──
const esc = (s) => s.replace(/&/g, '&amp;');
const rows = CONCEPTS.map((c) => `
<section class="row">
  <div class="icons">
    <div class="card"><div class="icon">${c.svg(false)}</div></div>
    <div class="mono"><div class="msvg">${c.svg(true)}</div><span>monochrome</span></div>
  </div>
  <div class="lockup">
    <div class="l-icon">${c.svg(false)}</div>
    <div class="l-text"><div class="wm">MediTike</div><div class="tag">SANTÉ AU TOGO</div></div>
  </div>
  <div class="why">
    <div class="num">0${c.num} — <span>${esc(c.name)}</span></div>
    <div class="sub">${esc(c.sub)}</div>
    <p><b>Idée.</b> ${esc(c.idea)}</p>
    <ul>${c.why.map((w) => `<li>${esc(w)}</li>`).join('')}</ul>
  </div>
</section>`).join('');

const html = `<!DOCTYPE html><html lang="fr"><head><meta charset="utf-8"><title>MediTike — 5 pistes de logo</title>
<style>
@font-face { font-family: "Space Grotesk"; src: url("../video/fonts/SpaceGrotesk.ttf") format("truetype"); font-weight: 100 900; font-display: block; }
@font-face { font-family: "Inter"; src: url("../video/fonts/Inter.ttf") format("truetype"); font-weight: 100 900; font-display: block; }
html, body { margin: 0; width: 1920px; background: #04120C; color: #F5F0E4; font-family: Inter, sans-serif; }
.sheet { position: relative; padding: 0 0 60px; overflow: hidden;
  background: radial-gradient(900px 700px at 18% 8%, rgba(217,185,115,.16), transparent 60%), radial-gradient(1000px 800px at 82% 70%, rgba(46,209,134,.16), transparent 60%), linear-gradient(160deg, #05170F, #0C3B28 70%, #071710); }
.sheet::after { content:""; position:absolute; inset:0; pointer-events:none; box-shadow: inset 0 0 240px rgba(0,0,0,.55); }
header { padding: 84px 90px 36px; border-bottom: 1px solid rgba(255,255,255,.1); }
.k { color:#2ED186; font-weight:700; font-size:22px; letter-spacing:4px; text-transform:uppercase; }
h1 { font-family:"Space Grotesk"; font-weight:700; font-size:92px; margin:18px 0 14px; letter-spacing:-1px; }
h1 span { background: linear-gradient(180deg,#F7F1E2,#B89968); -webkit-background-clip:text; background-clip:text; color:transparent; }
.lead { font-size:26px; line-height:1.45; color:#9DBBAE; max-width:1500px; }
.lead b { color:#F5F0E4; font-weight:600; }
.row { display:grid; grid-template-columns: 380px 660px 1fr; gap: 36px; align-items:center; padding: 44px 90px; border-bottom: 1px solid rgba(255,255,255,.07); }
.icons { display:flex; align-items:center; gap:26px; }
.card { width:300px; height:300px; border-radius:56px; background: linear-gradient(160deg,#071a12,#0b2a1d); border:1px solid rgba(255,255,255,.1); display:flex; align-items:center; justify-content:center; box-shadow: 0 30px 60px rgba(0,0,0,.45); }
.icon svg { width:224px; height:224px; display:block; }
.mono { display:flex; flex-direction:column; align-items:center; gap:10px; color:#9DBBAE; font-size:17px; }
.msvg svg { width:104px; height:104px; }
.lockup { display:flex; align-items:center; gap:30px; }
.l-icon svg { width:140px; height:140px; }
.wm { font-family:"Space Grotesk"; font-weight:700; font-size:92px; line-height:1; letter-spacing:-2px;
  background: linear-gradient(180deg,#F7F1E2 10%, #D9B973 55%, #B89968 100%); -webkit-background-clip:text; background-clip:text; color:transparent; }
.tag { font-size:19px; letter-spacing:6px; color:#9DBBAE; font-weight:600; margin-top:12px; }
.why .num { font-family:"Space Grotesk"; font-weight:700; font-size:38px; color:#D9B973; }
.why .num span { color:#F5F0E4; }
.why .sub { font-size:22px; color:#9DBBAE; margin:4px 0 16px; }
.why p { margin:0 0 12px; font-size:24px; line-height:1.4; }
.why b { color:#2ED186; }
.why ul { margin:0; padding-left:22px; font-size:21px; line-height:1.45; color:#C9D8CF; }
.why li { margin:4px 0; }
footer { padding: 30px 90px 0; font-size:20px; color:#9DBBAE; display:flex; justify-content:space-between; }
.sw { display:flex; gap:8px; align-items:center; }
.sw i { display:inline-block; width:18px; height:18px; border-radius:5px; margin-right:6px; vertical-align:middle; }
</style></head><body><div class="sheet">
<header>
  <div class="k">MediTike · identité visuelle · Lomé, Togo</div>
  <h1>Cinq pistes de logo <span>pour MediTike</span></h1>
  <div class="lead">Conçues à partir de l’ADN du projet : <b>la santé, au bon endroit</b>, pharmacies de garde la nuit, réponse des officines, Togo.
  Palette : verts <b>#1a6b4a / #0f5132</b>, or <b>#d9b973</b>, crème <b>#f5f0e4</b>, émeraude <b>#2ed184</b>. Chaque piste est livrée en SVG (couleur + monochrome) et PNG 1024 transparent.</div>
</header>
${rows}
<footer><div>Fichiers : download/logos/svg · download/logos/png · rendu typographique : Space Grotesk + Inter</div>
<div class="sw"><span><i style="background:#1a6b4a"></i>vert</span><span><i style="background:#0f5132"></i>profond</span><span><i style="background:#d9b973"></i>or</span><span><i style="background:#f5f0e4"></i>crème</span><span><i style="background:#2ed184"></i>émeraude</span></div></footer>
</div></body></html>`;
fs.writeFileSync(path.join(HERE, 'sheet.html'), html);

// ── rendu ──
async function main() {
  const server = spawn('python3', ['-m', 'http.server', String(PORT), '--bind', '127.0.0.1', '--directory', SCRIPTS], { stdio: 'ignore' });
  await new Promise(r => setTimeout(r, 600));
  const browser = await chromium.launch();
  const page = await (await browser.newContext({ viewport: { width: 1920, height: 1200 }, deviceScaleFactor: 1 })).newPage();
  page.on('pageerror', e => console.error('[page error]', e.message));
  await page.goto(`http://127.0.0.1:${PORT}/logos/sheet.html?${Date.now()}`);
  await page.evaluate(`(async()=>{await Promise.all([document.fonts.load('700 100px "Space Grotesk"'),document.fonts.load('600 20px Inter'),document.fonts.load('400 20px Inter'),document.fonts.load('700 20px Inter')]);await document.fonts.ready;})()`);
  const h = await page.evaluate(() => document.querySelector('.sheet').getBoundingClientRect().height);
  await page.setViewportSize({ width: 1920, height: Math.ceil(h) });
  await page.waitForTimeout(300);
  await page.screenshot({ path: path.join(OUT, 'MediTike-logos-5-propositions.png'), fullPage: true, type: 'png' });
  console.log('planche', Math.ceil(h), 'px');
  // PNG icônes (transparent)
  const p2 = await (await browser.newContext({ viewport: { width: 1024, height: 1024 }, deviceScaleFactor: 1 })).newPage();
  for (const c of CONCEPTS) {
    for (const [suffix, mono] of [['', false], ['-mono', true]]) {
      await p2.setContent(`<body style="margin:0;background:transparent"><div id="i" style="width:1024px;height:1024px">${c.svg(mono)}</div></body>`);
      await p2.locator('#i').screenshot({ path: path.join(OUT, 'png', `${slug(c)}${suffix}-1024.png`), omitBackground: true });
    }
  }
  await browser.close(); server.kill();
  // ZIP
  const zip = spawn('bash', ['-c', `cd "${OUT}/.." && rm -f MediTike-logos-5-propositions.zip && zip -q -r MediTike-logos-5-propositions.zip logos`]);
  await new Promise(r => zip.on('close', r));
  console.log('ok');
}
main().catch(e => { console.error(e); process.exit(1); });
