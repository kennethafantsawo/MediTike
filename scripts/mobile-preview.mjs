#!/usr/bin/env node
/** Aperçu QA de l'interface mobile (API simulée) → planche de captures. */
import { createRequire } from 'node:module';
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const require = createRequire(import.meta.url);
const { chromium } = require('/home/z/.npm-global/lib/node_modules/playwright');
const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const PORT = 8791;
const OUT = '/tmp/mobile-qa';
fs.mkdirSync(OUT, { recursive: true });

const iso = (d) => new Date(d).toISOString();
const monday = () => { const d = new Date(); d.setUTCDate(d.getUTCDate() - ((d.getUTCDay() + 6) % 7)); d.setUTCHours(0); return d; };
const m = monday(), m2 = new Date(m.getTime() + 7 * 86400000), m3 = new Date(m.getTime() + 14 * 86400000);
const DUTY = { weekStart: iso(m), duties: [
  ['SANTE', 'Près de NOPATO', '70 44 91 37', '22 21 00 97'], ['AKOFA', 'Av. Maman N’Danida Amoutivé', '22 21 00 97', '70 49 96 28'],
  ['CENTRE', 'ASSIVITO, face WATT', '91 03 83 83', '22 21 83 30'], ['CRISTAL', 'Face EPP BE-AKLASSOU, Bd Félix Houphouët-Boigny', '22 20 90 91', '70 44 40 18'],
  ['L’OCAM', 'Rue de l’ENTENTE', '92 85 99 55', '22 21 62 05'], ['ADJOLOLO', '1319, Rue de la Charité, près du CMS de Nyekonakpoe', '70 49 95 00', '97 93 86 59'],
].map(([name, address, phone1, phone2], i) => ({ id: 'd' + i, name, address, phone1, phone2, weekStart: iso(m), weekEnd: iso(m2) })), total: 6, availableWeeks: [iso(m), iso(m2), iso(m3)] };
const REQ = { requests: [
  { id: 'r1', productName: 'Amoxicilline 500 mg', status: 'responded', createdAt: iso(Date.now() - 2 * 86400000), responses: [
    { id: 'x1', available: true, price: 2500, note: 'Boîte de 12 disponible, pharmacie de garde ce soir.', createdAt: iso(Date.now() - 86400000), pharmacy: { id: 'p1', name: 'Pharmacie Centrale', phone1: '91 03 83 83', whatsapp: '70 44 40 18', address: 'ASSIVITO', district: 'Tokoin' } },
    { id: 'x2', available: false, price: null, note: 'Rupture actuellement, réception prévue jeudi.', createdAt: iso(Date.now() - 40000000), pharmacy: { id: 'p2', name: 'Santé', phone1: '70 44 91 37', whatsapp: null, address: 'Près de NOPATO', district: 'Lomé centre' } },
  ] },
  { id: 'r2', productName: 'Artéméther / Luméfantrine', status: 'open', createdAt: iso(Date.now() - 86400000), responses: [] },
] };
const STATS = { pharmacies: 15, medications: 48, cities: 3, dutyToday: 6 };
const MEDS = { medications: ['Paracétamol 500 mg', 'Paracétamol 1 g', 'Paracétamol sirop enfant', 'Paracétamol / Caféine'].map((n) => ({ id: null, name: n, genericName: 'Paracétamol', category: 'Antalgique' })), total: 4 };
const USER = { id: 'u1', phone: '+22890000000', fullName: 'Aya Kossi', role: 'client' };

async function mock(page, logged) {
  await page.route('https://medi-tike.vercel.app/**', async (route) => {
    const url = new URL(route.request().url());
    const p = url.pathname;
    const h = { 'Access-Control-Allow-Origin': '*', 'Content-Type': 'application/json' };
    let body = {}, status = 200;
    if (p === '/api/auth') body = { user: logged ? USER : null };
    else if (p === '/api/stats') body = STATS;
    else if (p === '/api/duty') body = DUTY;
    else if (p === '/api/medications') body = MEDS;
    else if (p === '/api/requests') body = REQ;
    else if (p === '/api/seed-demo') body = { ok: true, user: USER };
    else { status = 404; body = { error: 'not found' }; }
    await route.fulfill({ status, headers: h, body: JSON.stringify(body) });
  });
}

async function shot(page, name) { await page.waitForTimeout(350); await page.screenshot({ path: path.join(OUT, name + '.png') }); console.log('✓', name); }

async function main() {
  const server = spawn('python3', ['-m', 'http.server', String(PORT), '--bind', '127.0.0.1', '--directory', ROOT], { stdio: 'ignore' });
  await new Promise(r => setTimeout(r, 600));
  const browser = await chromium.launch();
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2, isMobile: true, hasTouch: true });
  // A · déconnecté
  let page = await ctx.newPage(); await mock(page, false);
  await page.goto(`http://127.0.0.1:${PORT}/mobile-app/index.html`); await page.waitForTimeout(700);
  await shot(page, '1-recherche');
  await page.fill('#q', 'para'); await shot(page, '2-suggestions');
  await page.click('.tab[data-tab="duty"]'); await shot(page, '3-garde');
  await page.click('.tab[data-tab="requests"]'); await shot(page, '4-demandes-invite');
  await page.click('.tab[data-tab="account"]'); await shot(page, '5-connexion');
  await page.click('.seg button[data-m="register"]'); await shot(page, '6-inscription');
  await page.close();
  // B · connecté
  page = await ctx.newPage(); await mock(page, true);
  await page.goto(`http://127.0.0.1:${PORT}/mobile-app/index.html`); await page.waitForTimeout(700);
  await page.click('.tab[data-tab="requests"]'); await page.waitForTimeout(500);
  await page.click('[data-toggle="r1"]'); await shot(page, '7-demandes-reponses');
  await page.click('#fab-new'); await shot(page, '8-nouvelle-demande');
  await page.keyboard.press('Escape'); await page.click('.tab[data-tab="account"]'); await shot(page, '9-compte');
  await page.close(); await browser.close(); server.kill();
}
main().catch(e => { console.error(e); process.exit(1); });
