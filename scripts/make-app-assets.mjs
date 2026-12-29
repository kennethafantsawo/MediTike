#!/usr/bin/env node
// Génère resources/icon.png (1024) et resources/splash.png (2732) pour @capacitor/assets.
import { createRequire } from 'node:module';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const require = createRequire(import.meta.url);
const { chromium } = require('/home/z/.npm-global/lib/node_modules/playwright');
const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const logo = fs.readFileSync(path.join(ROOT, 'public/logo.svg'), 'utf8');

const page = (size, kind, y0) => `<!doctype html><html><body style="margin:0;background:${kind === 'icon' ? 'linear-gradient(135deg,#1a6b4a,#0f5132 55%,#6b5a35)' : '#0f5132'}">
<canvas id="c" width="${size}" height="${size}"></canvas>
<script>
const c = document.getElementById('c'), x = c.getContext('2d');
const g = x.createLinearGradient(0, 0, ${size}, ${size});
g.addColorStop(0, '#1a6b4a'); g.addColorStop(0.55, '#0f5132'); g.addColorStop(1, '#6b5a35');
x.fillStyle = g; x.fillRect(0, 0, ${size}, ${size});
${kind === 'splash' ? `x.fillStyle = 'rgba(4,17,11,0.35)'; x.fillRect(0, 0, ${size}, ${size});` : ''}
const img = new Image();
img.onload = () => {
  const s = ${size} * ${kind === 'icon' ? 0.62 : 0.28};
  x.drawImage(img, (${size} - s) / 2, ${y0}, s, s);
  ${kind === 'splash' ? `
  x.fillStyle = '#F5F0E4'; x.textAlign = 'center'; x.font = '700 ${Math.round(size * 0.085)}px sans-serif';
  x.fillText('MediTike', ${size} / 2, ${y0} + ${size} * 0.28 + ${size} * 0.11);
  x.fillStyle = '#D9B973'; x.font = '600 ${Math.round(size * 0.026)}px sans-serif';
  x.fillText('S A N T É   A U   T O G O', ${size} / 2, ${y0} + ${size} * 0.28 + ${size} * 0.16);
  window.DONE = true;` : 'window.DONE = true;'}
};
img.src = 'data:image/svg+xml;base64,${Buffer.from(logo).toString('base64')}';
</script></body></html>`;

async function main() {
  fs.mkdirSync(path.join(ROOT, 'resources'), { recursive: true });
  const browser = await chromium.launch();
  const tab = await browser.newPage({ viewport: { width: 1024, height: 1024 } });
  for (const [file, size, kind] of [['icon.png', 1024, 'icon'], ['splash.png', 2732, 'splash']]) {
    await tab.setContent(page(size, kind, kind === 'icon' ? 0 : Math.round(size * 0.18)));
    await tab.waitForFunction('window.DONE === true');
    const url = await tab.evaluate(`document.getElementById('c').toDataURL('image/png')`);
    fs.writeFileSync(path.join(ROOT, 'resources', file), Buffer.from(url.split(',')[1], 'base64'));
    console.log('écrit', file, size);
  }
  await browser.close();
}
main().catch(e => { console.error(e); process.exit(1); });
