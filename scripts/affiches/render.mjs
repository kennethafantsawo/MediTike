#!/usr/bin/env node
/** Rend les affiches (JPEG 1080×1350, qualité 92) dans download/affiches/. */
import { createRequire } from 'node:module';
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const require = createRequire(import.meta.url);
const { chromium } = require('/home/z/.npm-global/lib/node_modules/playwright');
const HERE = path.dirname(fileURLToPath(import.meta.url));          // scripts/affiches
const SCRIPTS = path.resolve(HERE, '..');                            // scripts/
const OUT = path.resolve(SCRIPTS, '..', 'download', 'affiches');
const PORT = 8789;
async function main() {
  fs.mkdirSync(OUT, { recursive: true });
  const server = spawn('python3', ['-m', 'http.server', String(PORT), '--bind', '127.0.0.1', '--directory', SCRIPTS], { stdio: 'ignore' });
  await new Promise(r => setTimeout(r, 600));
  const browser = await chromium.launch();
  const page = await (await browser.newContext({ viewport: { width: 1080, height: 1350 } })).newPage();
  page.on('pageerror', e => console.error('[page error]', e.message));
  await page.goto(`http://127.0.0.1:${PORT}/affiches/poster.html?${Date.now()}`);
  await page.waitForFunction('window.FONTS_OK === true && window.POSTERS', null, { timeout: 60000 });
  const n = await page.evaluate('window.POSTERS.length');
  for (let i = 0; i < n; i++) {
    const slug = await page.evaluate(k => window.POSTERS[k].slug, i);
    await page.evaluate(k => window.drawPoster(k), i);
    const url = await page.evaluate(() => document.getElementById('poster').toDataURL('image/jpeg', 0.92));
    const file = path.join(OUT, `MediTike-affiche-${slug}.jpg`);
    fs.writeFileSync(file, Buffer.from(url.split(',')[1], 'base64'));
    console.log('écrit', path.basename(file));
  }
  await browser.close(); server.kill();
}
main().catch(e => { console.error(e); process.exit(1); });
