#!/usr/bin/env node
/**
 * Rendu du film MediTike : Playwright (Chromium) dessine chaque frame via
 * window.framePNG(f), les PNG sont écrits dans --out, puis encodés par ffmpeg.
 *
 *   node render.mjs --mode test --times 1.5,4,9.2 --out /tmp/render/test
 *   node render.mjs --mode full --parallel 2 --out /tmp/render/frames [--start 0 --end 600]
 */
import { createRequire } from 'node:module';
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const require = createRequire(import.meta.url);
const { chromium } = require('/home/z/.npm-global/lib/node_modules/playwright');
const HERE = path.dirname(fileURLToPath(import.meta.url));

const args = Object.fromEntries(process.argv.slice(2).reduce((acc, a, i, arr) => {
  if (a.startsWith('--')) acc.push([a.slice(2), (arr[i + 1] && !arr[i + 1].startsWith('--')) ? arr[i + 1] : 'true']);
  return acc;
}, []));
const MODE = args.mode || 'test';
const PARALLEL = parseInt(args.parallel || '2', 10);
const OUT = args.out || '/tmp/render/frames';
const PORT = 8787;

async function main() {
  fs.mkdirSync(OUT, { recursive: true });
  const timeline = JSON.parse(fs.readFileSync(path.join(HERE, 'timeline.json'), 'utf8'));
  // petit serveur HTTP pour fonts/logo
  const server = spawn('python3', ['-m', 'http.server', String(PORT), '--bind', '127.0.0.1', '--directory', HERE], { stdio: 'ignore' });
  await new Promise(r => setTimeout(r, 600));

  const browser = await chromium.launch({ args: ['--disable-lcd-text'] });
  const nPages = MODE === 'test' ? 1 : PARALLEL;
  const pages = [];
  for (let i = 0; i < nPages; i++) {
    const ctx = await browser.newContext({ viewport: { width: 1920, height: 1080 }, deviceScaleFactor: 1 });
    const page = await ctx.newPage();
    page.on('pageerror', e => console.error('[page error]', e.message));
    await page.goto(`http://127.0.0.1:${PORT}/film.html?${Date.now()}`);
    await page.waitForFunction('window.FONTS_OK === true', null, { timeout: 60000 });
    await page.evaluate(`window.init(${JSON.stringify(timeline)})`);
    pages.push(page);
  }
  const film = await pages[0].evaluate('window.FILM');
  console.log(`Film : ${film.duration.toFixed(2)}s · ${film.frames} frames · ${film.fps} fps`);
  film.scenes.forEach(s => console.log(`  ${s.id.padEnd(11)} ${s.start.toFixed(2)}s → ${(s.start + s.dur).toFixed(2)}s (vo ${s.voDur}s)`));

  const write = async (page, t, name) => {
    const url = await page.evaluate(f => window.framePNG(f), Math.round(t * film.fps));
    fs.writeFileSync(path.join(OUT, name), Buffer.from(url.split(',')[1], 'base64'));
  };

  const t0 = Date.now();
  if (MODE === 'test') {
    const times = (args.times || '1').split(',').map(Number);
    for (const t of times) {
      await write(pages[0], t, `t_${t.toFixed(2).padStart(6, '0')}.png`);
      console.log(`frame t=${t}s ok`);
    }
  } else {
    const start = parseInt(args.start || '0', 10);
    const end = Math.min(film.frames, parseInt(args.end || String(film.frames), 10));
    let done = 0;
    const queue = []; for (let f = start; f < end; f++) queue.push(f);
    // répartition round-robin par page
    const buckets = pages.map(() => []);
    queue.forEach((f, i) => buckets[i % pages.length].push(f));
    await Promise.all(pages.map(async (page, pi) => {
      for (const f of buckets[pi]) {
        const url = await page.evaluate(fr => window.framePNG(fr), f);
        fs.writeFileSync(path.join(OUT, `${String(f).padStart(5, '0')}.png`), Buffer.from(url.split(',')[1], 'base64'));
        done++;
        if (done % 60 === 0) {
          const el = (Date.now() - t0) / 1000;
          console.log(`${done}/${queue.length} frames · ${(done / el).toFixed(1)} fps rendu · ETA ${((queue.length - done) / (done / el)).toFixed(0)}s`);
        }
      }
    }));
    console.log(`Rendu terminé : ${queue.length} frames en ${((Date.now() - t0) / 1000).toFixed(0)}s`);
  }
  await browser.close();
  server.kill();
}
main().catch(e => { console.error(e); process.exit(1); });
