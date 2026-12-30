/* MediTike — application mobile native (interface embarquée).
   Parle à l'API du site (medi-tike.vercel.app) ; session par cookie HTTP-only gérée nativement
   (CapacitorHttp) ; notifications locales via @capacitor/local-notifications. */
'use strict';

const API = 'https://medi-tike.vercel.app';
const S = {
  user: undefined, tab: 'search', stats: null, duty: null, week: null, weeks: [], requests: null,
  q: '', suggestions: [], online: true, prefill: null, expanded: new Set(), authMode: 'login',
};
const $ = (s) => document.querySelector(s);
const esc = (v) => String(v ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const Cap = () => (typeof window !== 'undefined' && window.Capacitor && window.Capacitor.Plugins) || null;

/* ── icônes (traits, style lucide) ── */
const ICONS = {
  search: '<circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/>',
  pin: '<path d="M12 21s-7-5.5-7-11a7 7 0 0 1 14 0c0 5.5-7 11-7 11z"/><path d="M9.5 10h5M12 7.5v5"/>',
  phone: '<path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2z"/>',
  chat: '<path d="M4 5h16v11H9l-5 4z"/><path d="M8 9h8M8 12.5h5"/>',
  plus: '<path d="M12 5v14M5 12h14"/>',
  refresh: '<path d="M20 11a8 8 0 0 0-14.5-4.5L4 8"/><path d="M4 4v4h4"/><path d="M4 13a8 8 0 0 0 14.5 4.5L20 16"/><path d="M20 20v-4h-4"/>',
  shield: '<path d="M12 3l8 3v6c0 4.5-3.5 8-8 9-4.5-1-8-4.5-8-9V6z"/><path d="M9 12l2 2 4-4"/>',
  logout: '<path d="M10 4H5v16h5"/><path d="M14 8l4 4-4 4M18 12H9"/>',
  clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
  box: '<path d="M4 7l8-4 8 4v10l-8 4-8-4z"/><path d="M4 7l8 4 8-4M12 11v10"/>',
  user: '<circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 3.5-6.5 8-6.5s8 2.5 8 6.5"/>',
  check: '<path d="M5 12.5l4.5 4.5L19 7"/>',
  alert: '<circle cx="12" cy="12" r="9"/><path d="M12 8v5M12 16v.5"/>',
  chevron: '<path d="M9 6l6 6-6 6"/>',
};
const ic = (n, cls = '') => `<svg class="${cls}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">${ICONS[n] || ''}</svg>`;

/* ── API ── */
function setOnline(on) {
  S.online = on;
  $('#offline').classList.toggle('hidden', on);
}
async function api(path, opts = {}) {
  const init = { method: opts.method || 'GET', headers: { Accept: 'application/json', ...(opts.headers || {}) } };
  if (opts.body !== undefined) { init.headers['Content-Type'] = 'application/json'; init.body = JSON.stringify(opts.body); }
  try {
    const r = await fetch(API + path, init);
    const data = await r.json().catch(() => ({}));
    if (!S.online) setOnline(true);
    return { ok: r.ok, status: r.status, data };
  } catch (e) {
    setOnline(false);
    return { ok: false, status: 0, data: { error: 'Service injoignable. Vérifiez votre connexion Internet.' } };
  }
}

/* ── helpers ── */
const digits = (p) => String(p || '').replace(/\D/g, '').replace(/^228(?=\d{8}$)/, '228');
const waDigits = (p) => { const d = digits(p); if (d.length === 8) return '228' + d; return d; };
const telHref = (p) => `tel:+${digits(p).length === 8 ? '228' + digits(p) : digits(p)}`;
const waHref = (p, text) => `https://wa.me/${waDigits(p)}?text=${encodeURIComponent(text)}`;
const fmtDate = (iso) => { try { return new Intl.DateTimeFormat('fr-FR', { day: 'numeric', month: 'short' }).format(new Date(iso)); } catch { return ''; } };
const isoDate = (d) => new Date(d).toISOString().slice(0, 10);
function weekLabel(iso) {
  try {
    const s = new Date(iso); const e = new Date(s.getTime() + 6 * 86400000);
    const f = (d) => new Intl.DateTimeFormat('fr-FR', { day: 'numeric', month: 'short' }).format(d);
    return `du ${f(s)} au ${f(e)}`;
  } catch { return ''; }
}
const STATUS = { open: ['open', 'En attente'], responded: ['responded', 'Réponses reçues'], accepted: ['responded', 'Acceptée'], closed: ['closed', 'Close'], expired: ['expired', 'Expirée'], draft: ['closed', 'Brouillon'] };
const badge = (s) => { const [cls, label] = STATUS[s] || ['closed', s]; return `<span class="badge ${cls}"><i></i>${esc(label)}</span>`; };
const initials = (n) => (n || 'U').split(/\s+/).map((w) => w[0]).slice(0, 2).join('').toUpperCase();
const fcfa = (n) => Number(n || 0).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ' ') + ' FCFA';

/* ── toast & notifications ── */
let toastTimer = null;
function toast(msg, err = false) {
  const t = $('#toast'); t.textContent = msg; t.classList.toggle('err', err); t.classList.remove('hidden');
  clearTimeout(toastTimer); toastTimer = setTimeout(() => t.classList.add('hidden'), 3200);
}
async function notify(title, body) {
  const p = Cap(); if (!p || !p.LocalNotifications) return;
  try {
    const perm = await p.LocalNotifications.requestPermissions();
    if (perm.display !== 'granted') return;
    await p.LocalNotifications.schedule({ notifications: [{ title, body, id: Math.floor(Math.random() * 2e9), schedule: { at: new Date(Date.now() + 1200) } }] });
  } catch (e) { /* non bloquant */ }
}

/* ── navigation ── */
function setTab(tab) {
  S.tab = tab;
  document.querySelectorAll('.tab').forEach((b) => b.classList.toggle('active', b.dataset.tab === tab));
  const v = $('#view'); v.scrollTop = 0; v.scrollTo(0, 0); window.scrollTo(0, 0);
  if (tab === 'search') renderSearch(); else if (tab === 'duty') renderDuty(); else if (tab === 'requests') renderRequests(); else renderAccount();
}

/* ── vue : Recherche ── */
async function renderSearch() {
  const v = $('#view');
  v.innerHTML = brandHeader() + `
    <h1 class="title">Vos médicaments,<br><em>au bon endroit.</em></h1>
    <p class="lead">Pharmacies de garde en temps réel, prix en FCFA et réponses des officines partenaires — sans détour.</p>
    <div class="search">${ic('search')}<input id="q" type="search" placeholder="Médicament, principe actif…" autocomplete="off" value="${esc(S.q)}"><button class="clear hidden" id="qclear" aria-label="Effacer">×</button></div>
    <div id="suggest"></div>
    <div class="search-cta"><button class="btn btn-primary" style="flex:1" id="cta-request">${ic('chat')} Créer une demande</button><button class="btn btn-ghost" id="cta-duty">${ic('pin')} Garde</button></div>
    <div class="stats" id="stats">${S.stats ? statsHtml(S.stats) : '<div class="skel" style="height:76px"></div>'.repeat(3)}</div>
    <h2 class="section">Pharmacies de garde cette semaine <button class="more" id="more-duty">Voir tout</button></h2>
    <div id="duty-preview">${S.duty ? dutyListHtml(S.duty, 3) : '<div class="skel"></div>'.repeat(3)}</div>
    <div class="notice">${ic('shield')} Vos ordonnances et demandes sont protégées, et effacées après 72 heures.</div>
    <p class="about"><b>MediTike</b> · Santé au Togo · medi-tike.vercel.app</p>`;
  bindBrand();
  const q = $('#q');
  q.addEventListener('input', () => { S.q = q.value; $('#qclear').classList.toggle('hidden', !S.q); loadSuggestions(); });
  $('#qclear').addEventListener('click', () => { S.q = ''; q.value = ''; $('#qclear').classList.add('hidden'); S.suggestions = []; $('#suggest').innerHTML = ''; });
  $('#cta-request').addEventListener('click', () => openSheet(S.q));
  $('#cta-duty').addEventListener('click', () => setTab('duty'));
  $('#more-duty').addEventListener('click', () => setTab('duty'));
  if (!S.stats || !S.duty) { await Promise.all([loadStats(), loadDuty()]); }
  if (S.q) loadSuggestions();
}
let sugTimer = null, sugSeq = 0;
async function loadSuggestions() {
  clearTimeout(sugTimer); sugTimer = setTimeout(async () => {
    const q = S.q.trim(); if (q.length < 2) { S.suggestions = []; const el = $('#suggest'); if (el) el.innerHTML = ''; return; }
    const seq = ++sugSeq; const r = await api(`/api/medications?q=${encodeURIComponent(q)}&limit=6`);
    if (seq !== sugSeq) return; const el = $('#suggest'); if (!el) return;
    const list = (r.ok && r.data.medications) || [];
    if (!list.length) { el.innerHTML = ''; return; }
    el.innerHTML = `<div class="suggest">${list.map((m) => `<button data-name="${esc(m.name)}"><b>${esc(m.name)}</b><small>${esc(m.genericName || '')}</small></button>`).join('')}</div>`;
    el.querySelectorAll('button').forEach((b) => b.addEventListener('click', () => { S.q = b.dataset.name; const q = $('#q'); if (q) q.value = S.q; el.innerHTML = ''; openSheet(S.q); }));
  }, 260);
}
function statsHtml(s) {
  return `<div class="stat"><b>${s.pharmacies ?? '—'}</b><span>officines partenaires</span></div>
    <div class="stat"><b><em>${s.dutyToday ?? '—'}</em></b><span>de garde cette semaine</span></div>
    <div class="stat"><b>${s.cities ?? '—'}</b><span>ville(s) couverte(s)</span></div>`;
}
async function loadStats() { const r = await api('/api/stats'); if (r.ok) { S.stats = r.data; const el = $('#stats'); if (el && S.tab === 'search') el.innerHTML = statsHtml(S.stats); } }
async function loadDuty(week) {
  const r = await api('/api/duty' + (week ? `?week=${encodeURIComponent(week)}` : ''));
  if (!r.ok) return;
  S.duty = r.data; S.weeks = r.data.availableWeeks || []; S.week = isoDate(r.data.weekStart);
  if (S.tab === 'search') { const el = $('#duty-preview'); if (el) el.innerHTML = dutyListHtml(S.duty, 3); }
  if (S.tab === 'duty') renderDutyList();
}
function dutyListHtml(d, limit) {
  const items = (d.duties || []).slice(0, limit || 99);
  if (!items.length) return emptyState('box', 'Aucune pharmacie de garde', 'Pour cette semaine, aucune officine n’est encore répertoriée. Réessayez plus tard ou lancez une demande.');
  return items.map((p) => `
    <div class="card"><div class="row">
      <div class="icon-tile">${ic('pin')}</div>
      <div class="grow"><h3>${esc(p.name)}</h3><p>${esc(p.address || 'Lomé, Togo')}</p></div>
      <div class="actions">
        ${p.phone1 ? `<a class="icon-btn" href="${telHref(p.phone1)}" aria-label="Appeler">${ic('phone')}</a>` : ''}
        ${(p.phone1 || p.phone2) ? `<a class="icon-btn gold" href="${waHref(p.phone1 || p.phone2, 'Bonjour, êtes-vous de garde cette semaine ?')}" target="_blank" rel="noopener" aria-label="WhatsApp">${ic('chat')}</a>` : ''}
      </div></div></div>`).join('');
}

/* ── vue : Garde ── */
async function renderDuty() {
  const v = $('#view');
  v.innerHTML = brandHeader() + `
    <h1 class="title">Pharmacies de garde</h1>
    <p class="lead">La liste officielle du tour de garde, localisée et mise à jour. Touchez pour appeler ou écrire.</p>
    <div class="weeks" id="weeks">${S.weeks.map((w) => `<button class="chip ${w === S.week ? 'active' : ''}" data-w="${w}">${w === S.week ? 'Cette semaine' : 'Semaine du ' + fmtDate(w)}</button>`).join('')}</div>
    <div id="duty-list">${S.duty && S.tab ? dutyListHtml(S.duty) : '<div class="skel"></div>'.repeat(4)}</div>
    <div style="text-align:center;margin:6px 0 8px"><button class="btn btn-ghost btn-sm" id="duty-refresh">${ic('refresh')} Actualiser</button></div>`;
  bindBrand();
  v.querySelectorAll('#weeks .chip').forEach((c) => c.addEventListener('click', async () => { S.week = c.dataset.w; $('#duty-list').innerHTML = '<div class="skel"></div>'.repeat(4); await loadDuty(c.dataset.w); renderDuty(); }));
  $('#duty-refresh').addEventListener('click', () => loadDuty(S.week));
  if (!S.duty) { await loadDuty(); renderDuty(); }
}
function renderDutyList() { const el = $('#duty-list'); if (el && S.duty) el.innerHTML = dutyListHtml(S.duty); }

/* ── vue : Demandes ── */
async function renderRequests() {
  const v = $('#view');
  if (!S.user) {
    v.innerHTML = brandHeader() + emptyState('chat', 'Connectez-vous pour vos demandes', 'Une demande et toutes les pharmacies partenaires sont notifiées. Créez un compte en 30 secondes.', `<button class="btn btn-primary" id="go-account">${ic('user')} Se connecter</button>`);
    bindBrand(); $('#go-account').addEventListener('click', () => setTab('account')); return;
  }
  v.innerHTML = brandHeader() + `
    <h1 class="title">Vos demandes</h1>
    <p class="lead">Les officines partenaires répondent en quelques minutes, avec leur prix.</p>
    <div id="req-list">${S.requests ? requestsHtml(S.requests) : '<div class="skel"></div>'.repeat(3)}</div>
    <div style="text-align:center;margin:10px 0 4px"><button class="btn btn-ghost btn-sm" id="req-refresh">${ic('refresh')} Actualiser</button></div>
    <button class="fab" id="fab-new" aria-label="Nouvelle demande">${ic('plus')}</button>`;
  bindBrand();
  $('#req-refresh').addEventListener('click', loadRequests);
  $('#fab-new').addEventListener('click', () => openSheet(''));
  bindRequestActions();
  if (!S.requests) await loadRequests();
}
function bindRequestActions() {
  const en = $('#empty-new'); if (en) en.addEventListener('click', () => openSheet(''));
  document.querySelectorAll('#req-list [data-toggle]').forEach((b) => b.addEventListener('click', () => { const id = b.dataset.toggle; if (S.expanded.has(id)) S.expanded.delete(id); else S.expanded.add(id); $('#req-list').innerHTML = requestsHtml(S.requests); bindRequestActions(); }));
}
async function loadRequests() { if (!S.user) return; const r = await api('/api/requests'); if (r.ok) { S.requests = r.data.requests || []; if (S.tab === 'requests') { $('#req-list').innerHTML = requestsHtml(S.requests); bindRequestActions(); updateBadge(); } } }
function requestsHtml(list) {
  if (!list.length) return emptyState('chat', 'Aucune demande pour l’instant', 'Cherchez un médicament puis « Créer une demande » : les pharmacies de garde autour de vous sont notifiées.', `<button class="btn btn-primary" id="empty-new">${ic('plus')} Nouvelle demande</button>`);
  return list.map((rq) => {
    const n = (rq.responses || []).length; const open = S.expanded.has(rq.id);
    return `<div class="card">
      <div class="row"><div class="icon-tile">${ic('box')}</div><div class="grow"><h3 class="wrap">${esc(rq.productName)}</h3><p>${fmtDate(rq.createdAt)} · ${n ? n + ' réponse' + (n > 1 ? 's' : '') : 'aucune réponse'}</p></div>${badge(rq.status)}</div>
      ${n ? `<button class="btn btn-ghost btn-sm" style="margin-top:10px;width:100%" data-toggle="${esc(rq.id)}">${open ? 'Masquer les réponses' : 'Voir les réponses'} ${ic('chevron')}</button>` : ''}
      ${n && open ? `<div class="responses">${rq.responses.map((r) => `
        <div class="response">
          <div class="top"><b>${esc(r.pharmacy?.name || 'Pharmacie')}</b><span class="avail ${r.available ? '' : 'no'}">${r.available ? 'Disponible' : 'Indisponible'}</span></div>
          <div class="meta">${esc(r.pharmacy?.district || r.pharmacy?.address || '')}${r.pharmacy?.phone1 ? ' · ' + esc(r.pharmacy.phone1) : ''}</div>
          ${r.available && r.price ? `<div class="price" style="margin-top:6px;font-family:var(--display);font-weight:700">${fcfa(r.price)}</div>` : ''}
          ${r.note ? `<div class="note">${esc(r.note)}</div>` : ''}
          ${r.available && r.pharmacy ? `<div class="actions" style="margin:10px 0 0;justify-content:flex-end">
            ${r.pharmacy.phone1 ? `<a class="icon-btn" href="${telHref(r.pharmacy.phone1)}">${ic('phone')}</a>` : ''}
            ${(r.pharmacy.whatsapp || r.pharmacy.phone1) ? `<a class="icon-btn gold" href="${waHref(r.pharmacy.whatsapp || r.pharmacy.phone1, `Bonjour, vous avez répondu à ma demande « ${rq.productName} » sur MediTike.`)}" target="_blank" rel="noopener">${ic('chat')}</a>` : ''}
          </div>` : ''}
        </div>`).join('')}</div>` : ''}
    </div>`;
  }).join('');
}
function updateBadge() { const n = (S.requests || []).filter((r) => (r.responses || []).length).length; const t = document.querySelector('.tab[data-tab="requests"]'); t.querySelector('.count')?.remove(); if (n) t.insertAdjacentHTML('beforeend', `<span class="count">${n}</span>`); }

/* ── feuille nouvelle demande ── */
function openSheet(prefill) {
  if (!S.user) { S.prefill = prefill || ''; setTab('account'); toast('Connectez-vous pour envoyer une demande'); return; }
  $('#req-product').value = prefill || ''; $('#req-note').value = ''; $('#req-error').classList.add('hidden');
  $('#sheet-backdrop').classList.remove('hidden'); const sh = $('#sheet'); sh.classList.remove('hidden'); requestAnimationFrame(() => sh.classList.add('open'));
}
function closeSheet() { const sh = $('#sheet'); sh.classList.remove('open'); $('#sheet-backdrop').classList.add('hidden'); setTimeout(() => sh.classList.add('hidden'), 300); }
async function sendRequest() {
  const productName = $('#req-product').value.trim(); const note = $('#req-note').value.trim();
  const err = $('#req-error');
  if (productName.length < 2) { err.textContent = 'Indiquez le médicament recherché (2 caractères minimum).'; err.classList.remove('hidden'); return; }
  const btn = $('#req-send'); btn.disabled = true; btn.textContent = 'Envoi en cours…';
  const r = await api('/api/requests', { method: 'POST', body: { productName, note: note || undefined } });
  btn.disabled = false; btn.textContent = 'Envoyer aux pharmacies de garde';
  if (!r.ok) { err.textContent = r.data.error || 'Envoi impossible.'; err.classList.remove('hidden'); if (r.status === 401) { S.user = null; closeSheet(); setTab('account'); } return; }
  closeSheet(); S.requests = null; S.q = ''; toast(`Demande envoyée — ${r.data.request?.notifiedPharmacies ?? 'pharmacies'} notifiées`);
  await notify('Demande envoyée', `« ${productName} » : les pharmacies de garde autour de vous ont été notifiées.`);
  setTab('requests');
}

/* ── vue : Compte ── */
async function renderAccount() {
  const v = $('#view'); bindBrand();
  if (S.user === undefined) { v.innerHTML = brandHeader() + '<div class="skel" style="height:120px"></div>'; return; }
  if (!S.user) { renderAuth(); return; }
  if (S.user.role !== 'client') {
    v.innerHTML = brandHeader() + emptyState('shield', 'Compte pharmacien', 'Cette application est destinée aux patients. Gérez vos réponses depuis l’espace pharmacien du site.', `<button class="btn btn-danger" id="logout">${ic('logout')} Se déconnecter</button>`);
    $('#logout').addEventListener('click', logout); return;
  }
  const n = (S.requests || []).length;
  v.innerHTML = brandHeader() + `
    <div class="profile"><div class="avatar">${esc(initials(S.user.fullName || S.user.phone))}</div><div><h3>${esc(S.user.fullName || 'Utilisateur')}</h3><p>${esc(S.user.phone)} · compte patient</p></div></div>
    <div class="card">
      <div class="kv"><span>Demandes envoyées</span><b>${n}</b></div>
      <div class="kv"><span>Réponses reçues</span><b>${(S.requests || []).reduce((a, r) => a + (r.responses?.length || 0), 0)}</b></div>
      <div class="kv"><span>Données</span><b>effacées après 72 h</b></div>
    </div>
    <h2 class="section">Changer le mot de passe</h2>
    <div class="card">
      <label class="field"><span>Mot de passe actuel</span><input id="pw-cur" type="password" autocomplete="current-password"></label>
      <label class="field"><span>Nouveau mot de passe</span><input id="pw-new" type="password" autocomplete="new-password" placeholder="8 caractères, lettre, chiffre, symbole"></label>
      <p class="field-error hidden" id="pw-error"></p>
      <button class="btn btn-ghost btn-block" id="pw-save">${ic('check')} Mettre à jour</button>
    </div>
    <div style="margin:14px 0 10px"><button class="btn btn-danger btn-block" id="logout">${ic('logout')} Se déconnecter</button></div>
    <p class="about"><b>MediTike</b> · Santé au Togo · medi-tike.vercel.app · version 2.1</p>`;
  $('#logout').addEventListener('click', logout);
  $('#pw-save').addEventListener('click', async () => {
    const e2 = $('#pw-error');
    const r = await api('/api/client/settings', { method: 'PATCH', body: { action: 'change-password', currentPassword: $('#pw-cur').value, newPassword: $('#pw-new').value } });
    if (!r.ok) { e2.textContent = r.data.error || 'Impossible de modifier le mot de passe.'; e2.classList.remove('hidden'); return; }
    $('#pw-cur').value = ''; $('#pw-new').value = ''; e2.classList.add('hidden'); toast('Mot de passe mis à jour');
  });
}
function renderAuth() {
  const v = $('#view'); const reg = S.authMode === 'register';
  v.innerHTML = brandHeader() + `
    <h1 class="title">${reg ? 'Créez votre compte' : 'Bon retour'}</h1>
    <p class="lead">${reg ? '30 secondes, sans carte, sans engagement.' : 'Accédez à vos demandes et aux réponses des pharmacies.'}</p>
    <div class="seg"><button class="${reg ? '' : 'active'}" data-m="login">Connexion</button><button class="${reg ? 'active' : ''}" data-m="register">Inscription</button></div>
    ${reg ? `<label class="field"><span>Nom complet</span><input id="f-name" type="text" autocomplete="name" placeholder="Ex. Aya Kossi"></label>` : ''}
    <label class="field"><span>Téléphone (Togo)</span><input id="f-phone" type="tel" inputmode="tel" autocomplete="tel" placeholder="+228 90 00 00 00"></label>
    <label class="field"><span>Mot de passe</span><input id="f-pass" type="password" autocomplete="${reg ? 'new-password' : 'current-password'}" placeholder="8 caractères, lettre, chiffre, symbole"></label>
    <p class="field-error hidden" id="f-error"></p>
    <button class="btn btn-primary btn-block" id="f-submit">${reg ? 'Créer mon compte' : 'Se connecter'}</button>
    <button class="btn btn-ghost btn-block" style="margin-top:10px" id="f-demo">${ic('check')} Essayer avec un compte démo</button>
    <div class="notice">${ic('shield')} Vos données restent les vôtres : prescriptions protégées, effacées après 72 heures.</div>`;
  v.querySelectorAll('.seg button').forEach((b) => b.addEventListener('click', () => { S.authMode = b.dataset.m; renderAuth(); }));
  $('#f-submit').addEventListener('click', () => submitAuth(reg));
  $('#f-demo').addEventListener('click', async () => { const r = await api('/api/seed-demo', { method: 'POST' }); if (r.ok) { S.user = r.data.user; S.requests = null; toast('Compte démo ouvert'); setTab('requests'); } else toast(r.data.error || 'Démo indisponible', true); });
  if (S.prefill) $('#f-phone').focus();
}
async function submitAuth(register) {
  const errEl = $('#f-error');
  const phone = ($('#f-phone')?.value || '').trim(), password = $('#f-pass')?.value || '';
  const fullName = ($('#f-name')?.value || '').trim();
  const body = register ? { action: 'register', phone, password, fullName } : { action: 'login', phone, password };
  const btn = $('#f-submit'); btn.disabled = true;
  const r = await api('/api/auth', { method: 'POST', body });
  btn.disabled = false;
  if (!r.ok) { errEl.textContent = r.data.error || 'Opération impossible.'; errEl.classList.remove('hidden'); return; }
  S.user = r.data.user; S.requests = null;
  toast(register ? 'Compte créé' : 'Connecté');
  const prefill = S.prefill; S.prefill = null;
  setTab('requests');
  if (prefill) setTimeout(() => openSheet(prefill), 350);
}
async function logout() { await api('/api/auth', { method: 'DELETE' }); S.user = null; S.requests = null; S.expanded.clear(); toast('Déconnecté'); setTab('account'); }

/* ── éléments communs ── */
function brandHeader() {
  return `<header class="brand"><img src="logo.svg" alt="MediTike"><div><div class="name">MediTike</div><div class="tag">Santé au Togo</div></div>
    <div class="status"><i></i>${S.online ? 'Temps réel' : 'Hors ligne'}</div></header>`;
}
function bindBrand() { /* réserves pour interactions d'en-tête */ }
function emptyState(icon, title, text, action = '') {
  return `<div class="empty">${ic(icon)}<b>${esc(title)}</b><span>${esc(text)}</span>${action ? `<div style="margin-top:14px">${action}</div>` : ''}</div>`;
}

/* ── démarrage ── */
document.querySelectorAll('.tab').forEach((b) => b.addEventListener('click', () => setTab(b.dataset.tab)));
$('#retry').addEventListener('click', () => { setOnline(true); init(); });
$('#sheet-backdrop').addEventListener('click', closeSheet);
$('#req-send').addEventListener('click', sendRequest);
window.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeSheet(); });

async function init() {
  const r = await api('/api/auth');
  S.user = r.ok ? (r.data.user || null) : null;
  if (S.user) { await loadRequests(); }
  setTab('search');
  if (S.prefill && S.user) setTimeout(() => openSheet(S.prefill), 400);
}
init();
