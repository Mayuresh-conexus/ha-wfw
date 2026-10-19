// HealthApp tutorial recording engine.
//
// A video is a list of scenes: { say: 'narration', do: async (d) => { ...actions } }.
// Narration is synthesised first (edge-tts neural voice) so each scene lasts exactly as
// long as its voice-over: actions run while the narrator speaks, then the scene waits for
// the sentence to finish. Frames are captured with the Chrome screencast API at 1920x1080
// and muxed with the narration by ffmpeg — real-time capture, no slowed playback.
import { chromium } from 'playwright';
import { startLive } from './live.mjs';
import { spawn } from 'node:child_process';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';

export const BASE = process.env.BASE || 'http://127.0.0.1:8124';
export const VOICE = process.env.VOICE || 'en-US-AvaMultilingualNeural';
export const RATE = process.env.RATE || '+4%';
const ROOT = path.dirname(new URL(import.meta.url).pathname).replace(/^\/(\w:)/, '$1');
const CACHE = path.join(ROOT, '.cache', 'tts');
const WORK = path.join(ROOT, '.cache', 'work');
const OUT = path.resolve(ROOT, '..', '..', '..', 'public', 'tutorials', 'videos'); // served at /tutorials/videos
const VIEW = { width: 1600, height: 900 };
const SCALE = 1.2; // 1600x900 CSS px -> 1920x1080 frames, crisp text
const SCENE_GAP = process.env.DRY ? 0 : 0.45; // seconds of breathing room after each sentence

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
const now = () => Date.now() / 1000;

function run(cmd, args, opts = {}) {
  return new Promise((resolve, reject) => {
    const p = spawn(cmd, args, { stdio: ['ignore', 'pipe', 'pipe'], ...opts });
    let out = '', err = '';
    p.stdout.on('data', (b) => (out += b));
    p.stderr.on('data', (b) => (err += b));
    p.on('close', (code) => (code === 0 ? resolve(out) : reject(new Error(`${cmd} failed (${code}): ${err.slice(-1500)}`))));
  });
}

// ---------------------------------------------------------------- narration
async function tts(text) {
  fs.mkdirSync(CACHE, { recursive: true });
  const key = crypto.createHash('sha1').update(`${VOICE}|${RATE}|${text}`).digest('hex').slice(0, 16);
  const mp3 = path.join(CACHE, `${key}.mp3`);
  const srt = path.join(CACHE, `${key}.srt`);
  if (!fs.existsSync(mp3) || fs.statSync(mp3).size < 1000) {
    for (let attempt = 1; ; attempt++) {
      try {
        await run('python', ['-m', 'edge_tts', '--voice', VOICE, `--rate=${RATE}`, '--text', text,
          '--write-media', mp3, '--write-subtitles', srt]);
        break;
      } catch (e) {
        if (attempt >= 4) throw e;
        await sleep(1500 * attempt);
      }
    }
  }
  const dur = parseFloat(await run('ffprobe', ['-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', mp3]));
  const cues = fs.existsSync(srt) ? parseSubs(fs.readFileSync(srt, 'utf8')) : [{ start: 0, end: dur, text }];
  return { mp3, dur, cues };
}

function parseSubs(src) {
  const t = (s) => { const [h, m, rest] = s.replace(',', '.').split(':'); return +h * 3600 + +m * 60 + parseFloat(rest); };
  const cues = [];
  for (const block of src.replace(/\r/g, '').split(/\n\n+/)) {
    const m = block.match(/(\d+:\d+:\d+[.,]\d+)\s*-->\s*(\d+:\d+:\d+[.,]\d+)\s*\n([\s\S]+)/);
    if (m) cues.push({ start: t(m[1]), end: t(m[2]), text: m[3].trim().replace(/\n/g, ' ') });
  }
  return cues;
}

async function pool(items, n, fn) {
  const res = new Array(items.length);
  let i = 0;
  await Promise.all(Array.from({ length: n }, async () => { while (i < items.length) { const k = i++; res[k] = await fn(items[k], k); } }));
  return res;
}

// ---------------------------------------------------------------- in-page overlays
const OVERLAY_INIT = () => {
  const boot = () => {
    if (document.getElementById('__tut_cursor')) return;
    const st = document.createElement('style');
    st.textContent = `
      #__tut_cursor{position:fixed;left:0;top:0;width:26px;height:26px;z-index:2147483647;pointer-events:none;
        transition:opacity .25s;filter:drop-shadow(0 2px 3px rgba(0,0,0,.35))}
      .__tut_ripple{position:fixed;width:34px;height:34px;margin:-17px 0 0 -17px;border-radius:50%;z-index:2147483646;
        pointer-events:none;border:3px solid #F98713;animation:__tut_rip .55s ease-out forwards}
      @keyframes __tut_rip{from{transform:scale(.35);opacity:1}to{transform:scale(1.6);opacity:0}}
      .__tut_ring{position:absolute;z-index:2147483640;pointer-events:none;border-radius:10px;
        box-shadow:0 0 0 3px #F98713,0 0 0 9px rgba(249,135,19,.22);transition:opacity .35s;animation:__tut_pulse 1.4s ease-in-out infinite}
      @keyframes __tut_pulse{50%{box-shadow:0 0 0 3px #F98713,0 0 0 14px rgba(249,135,19,.12)}}
      #__tut_card{position:fixed;inset:0;z-index:2147483645;display:flex;flex-direction:column;justify-content:center;
        padding:0 9vw;background:radial-gradient(1200px 700px at 80% 110%,rgba(249,135,19,.28),transparent 60%),
        linear-gradient(135deg,#062a43,#093E62 55%,#0d4f7c);color:#fff;font-family:Inter,ui-sans-serif,system-ui,sans-serif;
        opacity:0;transition:opacity .45s ease}
      #__tut_card.on{opacity:1}
      #__tut_card .k{font-size:15px;letter-spacing:.18em;text-transform:uppercase;color:#F9A54A;font-weight:600;margin-bottom:22px}
      #__tut_card .t{font-size:58px;font-weight:700;line-height:1.08;max-width:1050px;letter-spacing:-.02em}
      #__tut_card .s{font-size:22px;line-height:1.5;color:rgba(255,255,255,.78);margin-top:22px;max-width:900px}
      #__tut_card .chips{display:flex;gap:10px;flex-wrap:wrap;margin-top:34px}
      #__tut_card .chips span{border:1px solid rgba(255,255,255,.25);border-radius:999px;padding:8px 16px;font-size:16px;color:rgba(255,255,255,.88)}
      #__tut_card .bar{position:absolute;left:9vw;bottom:70px;display:flex;align-items:center;gap:12px;font-size:15px;color:rgba(255,255,255,.6)}
      #__tut_card .bar b{width:34px;height:4px;border-radius:2px;background:#F98713;display:inline-block}
      #__tut_ref{position:fixed;left:50%;bottom:34px;z-index:2147483644;transform:translate(-50%,24px);opacity:0;
        transition:all .4s cubic-bezier(.2,.8,.2,1);display:flex;align-items:center;gap:14px;background:#093E62;color:#fff;
        border-radius:14px;padding:13px 22px 13px 14px;font:500 17px Inter,ui-sans-serif,system-ui,sans-serif;
        box-shadow:0 14px 40px rgba(6,42,67,.35)}
      #__tut_ref.on{transform:translate(-50%,0);opacity:1}
      #__tut_ref .n{background:#F98713;border-radius:9px;padding:6px 11px;font-weight:700;font-size:15px;white-space:nowrap}
      #__tut_ref small{display:block;font-size:13px;color:rgba(255,255,255,.65);font-weight:400}`;
    document.documentElement.appendChild(st);
    const c = document.createElement('div');
    c.id = '__tut_cursor';
    c.innerHTML = '<svg viewBox="0 0 24 24" width="26" height="26"><path d="M4 2.5l15.5 9.2-6.8 1.6 3.9 7.3-2.9 1.5-3.9-7.4L4.6 19z" fill="#111" stroke="#fff" stroke-width="1.6" stroke-linejoin="round"/></svg>';
    let pos = { x: -40, y: -40 };
    try { pos = JSON.parse(sessionStorage.getItem('__tut_pos')) || pos; } catch {}
    const place = (x, y) => { c.style.transform = `translate(${x - 4}px,${y - 2}px)`; };
    place(pos.x, pos.y);
    document.documentElement.appendChild(c);
    addEventListener('mousemove', (e) => { place(e.clientX, e.clientY); try { sessionStorage.setItem('__tut_pos', JSON.stringify({ x: e.clientX, y: e.clientY })); } catch {} }, true);
    addEventListener('mousedown', (e) => {
      const r = document.createElement('div'); r.className = '__tut_ripple';
      r.style.left = e.clientX + 'px'; r.style.top = e.clientY + 'px';
      document.documentElement.appendChild(r); setTimeout(() => r.remove(), 600);
    }, true);
  };
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', boot); else boot();
};

// ---------------------------------------------------------------- director
export class Director {
  constructor(page, video) {
    this.page = page; this.video = video; this.mouse = { x: 800, y: 450 };
    // count in-flight Livewire requests ('networkidle' never settles on pages that poll)
    this.pending = 0;
    const lw = (r) => r.url().includes('/livewire/');
    page.on('request', (r) => { if (lw(r)) this.pending++; });
    const done = (r) => { if (lw(r)) this.pending = Math.max(0, this.pending - 1); };
    page.on('requestfinished', done);
    page.on('requestfailed', done);
    page.on('framenavigated', (f) => { if (f === page.mainFrame()) this.pending = 0; });
  }

  // ---- low level motion
  async moveTo(x, y, ms) {
    const { x: sx, y: sy } = this.mouse;
    const dist = Math.hypot(x - sx, y - sy);
    ms = ms ?? Math.min(750, 260 + dist * 0.45);
    const steps = Math.max(8, Math.round(ms / 16));
    for (let i = 1; i <= steps; i++) {
      const t = i / steps, e = t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2;
      // slight arc so the path does not look robotic
      const arc = Math.sin(Math.PI * t) * Math.min(40, dist * 0.06);
      await this.page.mouse.move(sx + (x - sx) * e, sy + (y - sy) * e - arc);
    }
    this.mouse = { x, y };
  }

  loc(target) {
    if (typeof target !== 'string') return target;
    const p = this.page;
    return p.locator('button:visible, a:visible, [role=tab]:visible, .fi-tabs-item:visible')
      .filter({ hasText: new RegExp(`^\\s*${esc(target)}\\s*$`, 'i') }).first();
  }

  async reveal(l) {
    await l.waitFor({ state: 'visible', timeout: 15000 });
    const inView = await l.evaluate((el) => {
      const r = el.getBoundingClientRect();
      return r.top >= 70 && r.bottom <= innerHeight - 20;
    });
    if (!inView) {
      await l.evaluate((el) => el.scrollIntoView({ behavior: 'smooth', block: 'center' }));
      await sleep(350);
    }
    // wait until the smooth scroll has settled, so the click lands where the element really is
    let prev = await l.boundingBox();
    for (let i = 0; i < 40; i++) {
      await sleep(80);
      const b = await l.boundingBox();
      if (b && prev && Math.abs(b.y - prev.y) < 0.5 && Math.abs(b.x - prev.x) < 0.5) return b;
      prev = b;
    }
    return prev;
  }

  async hover(target, { dx = 0.5, dy = 0.5 } = {}) {
    const l = this.loc(target);
    const b = await this.reveal(l);
    await this.moveTo(b.x + b.width * dx, b.y + b.height * dy);
    return l;
  }

  async click(target, opts = {}) {
    const l = await this.hover(target, opts);
    await sleep(110);
    await this.page.mouse.down(); await sleep(70); await this.page.mouse.up();
    await sleep(opts.after ?? 350);
    return l;
  }

  async ripple() { // click feedback without a real click
    await this.page.evaluate(({ x, y }) => {
      const r = document.createElement('div'); r.className = '__tut_ripple';
      r.style.left = x + 'px'; r.style.top = y + 'px';
      document.documentElement.appendChild(r); setTimeout(() => r.remove(), 600);
    }, this.mouse);
  }

  async keys(text, { delay = 38 } = {}) {
    for (const ch of text) {
      await this.page.keyboard.type(ch);
      await sleep(delay * (0.55 + Math.random() * 0.9) + (ch === ' ' ? 25 : 0));
    }
  }

  async pause(ms) { await sleep(ms); }

  async scroll(dy, ms = 700) {
    await this.page.evaluate(([dy, ms]) => new Promise((done) => {
      const el = document.querySelector('.fi-modal-window:not([hidden]) .fi-modal-content') || document.scrollingElement;
      const y0 = el.scrollTop, t0 = performance.now();
      const step = (t) => {
        const k = Math.min(1, (t - t0) / ms), e = k < 0.5 ? 2 * k * k : 1 - Math.pow(-2 * k + 2, 2) / 2;
        el.scrollTop = y0 + dy * e; k < 1 ? requestAnimationFrame(step) : done();
      };
      requestAnimationFrame(step);
    }), [dy, ms]);
    await sleep(120);
  }

  async scrollTop(ms = 600) {
    const y = await this.page.evaluate(() => document.scrollingElement.scrollTop);
    if (y > 0) await this.scroll(-y, ms);
  }

  // ---- navigation
  async goto(urlPath) {
    await this.page.goto(`${BASE}/${urlPath.replace(/^\//, '')}`, { waitUntil: 'load' });
    await this.settle();
  }

  async nav(label) { // click a sidebar entry
    const l = this.page.locator('.fi-sidebar-item-button:visible').filter({ hasText: new RegExp(`^\\s*${esc(label)}\\s*\\d*\\s*$`) }).first();
    const before = this.page.url();
    await this.click(l, { after: 0 });
    const moved = await this.page.waitForURL((u) => u.toString() !== before, { timeout: 4000 }).then(() => true, () => false);
    if (!moved) { console.log(`  (nav ${label}: synthetic click ignored, retrying)`); await l.click(); await this.page.waitForURL((u) => u.toString() !== before); }
    await this.settle();
  }

  async open(target, opts) { // click something that navigates to another page
    const before = this.page.url();
    await this.click(target, { ...opts, after: 0 });
    await this.page.waitForURL((u) => u.toString() !== before, { timeout: 15000 });
    await this.settle();
  }

  async waitIdle(ms = 8000) { // wait until no Livewire request is in flight
    const t = Date.now();
    await sleep(60); // let a just-triggered request start
    while (this.pending > 0 && Date.now() - t < ms) await sleep(50);
  }

  async settle() {
    await this.page.waitForLoadState('load').catch(() => {});
    await this.waitIdle(4000);
    await sleep(300);
  }

  // ---- Filament form helpers
  field(label, nth = 0) {
    const re = new RegExp(`^\\s*${esc(label)}\\s*\\*?\\s*$`);
    // an open modal takes precedence: its labels often repeat the page form behind it
    const scope = this.page.locator('.fi-modal-window:visible').last().or(this.page.locator('body')).last();
    return scope.locator('label:visible, .fi-fo-field-wrp-label:visible').filter({ hasText: re }).nth(nth)
      .locator('xpath=ancestor::div[contains(concat(" ",normalize-space(@class)," ")," fi-fo-field-wrp ")][1]');
  }

  async type(label, text, { nth = 0, clear = false, delay } = {}) {
    await this.waitIdle(); // typing during an in-flight Livewire request gets overwritten by its response
    const wrap = this.field(label, nth);
    const rich = wrap.locator('trix-editor, .ProseMirror');
    const input = (await rich.count()) ? rich.first()
      : wrap.locator('input:visible:not([type=file]):not([type=checkbox]):not([type=radio]), textarea:visible').first();
    await this.click(input, { dx: 0.18, after: 120 });
    // an overlapping element (e.g. a FilePond list) can swallow the click: make sure the field has focus
    await input.evaluate((el) => { if (document.activeElement !== el && !el.contains(document.activeElement)) el.focus(); });
    if (clear) { await this.page.keyboard.press('Control+A'); await this.page.keyboard.press('Backspace'); }
    await this.keys(text, { delay });
    await sleep(150);
  }

  async date(label, iso, { nth = 0 } = {}) { // native date/time inputs
    const input = this.field(label, nth).locator('input:not([type=hidden])').first();
    await this.click(input, { dx: 0.2, after: 150 });
    await input.fill(iso);
    await input.dispatchEvent('change');
    await sleep(300);
  }

  async choose(label, values, { nth = 0, search = true } = {}) {
    values = [].concat(values);
    const wrap = this.field(label, nth);
    const choices = wrap.locator('.choices').first();
    await wrap.waitFor({ state: 'visible' });
    // Choices.js initialises asynchronously (e.g. just after a modal opens)
    if (await wrap.locator('select[hidden], select.choices__input').count()) await choices.waitFor({ state: 'attached', timeout: 10000 });
    if (await choices.count()) {
      for (const v of values) {
        await this.click(choices.locator('.choices__inner'), { dx: 0.35, after: 250 });
        const searchable = await choices.locator('input.choices__input--cloned').count();
        if (search && searchable) await this.keys(v.slice(0, Math.min(v.length, 6)), { delay: 55 });
        const opt = choices.locator('.choices__list--dropdown .choices__item--choice:not(.has-no-results):not(.has-no-choices)')
          .filter({ hasText: new RegExp(esc(v), 'i') }).first();
        await opt.waitFor({ state: 'visible', timeout: 15000 });
        await this.click(opt, { dx: 0.3, after: 300 });
      }
      // close the dropdown without moving focus to the next field (Tab would open the next select)
      await this.page.evaluate(() => document.activeElement?.blur());
    } else {
      // native <select>: a real click opens an OS popup that swallows the next click, so
      // show the cursor + ripple, then set the option directly
      const sel = wrap.locator('select').first();
      await this.hover(sel, { dx: 0.3 });
      await this.ripple();
      await sleep(250);
      await sel.selectOption({ label: values[0] });
    }
    await sleep(350);
  }

  async upload(label, file, { nth = 0 } = {}) { // FilePond drop zone
    const wrap = this.field(label, nth);
    await this.hover(wrap.locator('.filepond--root').first(), { dy: 0.5 });
    await this.ripple();
    await wrap.locator('input[type=file]').first().setInputFiles(path.isAbsolute(file) ? file : path.join(ROOT, 'assets', file));
    await wrap.locator('.filepond--item[data-filepond-item-state="processing-complete"], .filepond--item[data-filepond-item-state="idle"]').first()
      .waitFor({ timeout: 20000 }).catch(() => {});
    await sleep(600);
    await this.waitIdle();
  }

  async toggle(label, option, { nth = 0 } = {}) { // ToggleButtons
    const btn = this.field(label, nth).locator('label:visible').filter({ hasText: new RegExp(`^\\s*${esc(option)}\\s*$`) }).first();
    await this.click(btn, { after: 250 });
  }

  async switch(label, { nth = 0 } = {}) { // Toggle switch
    await this.click(this.field(label, nth).locator('button[role=switch]').first(), { after: 250 });
  }

  async search(text) {
    const input = this.page.locator('.fi-ta-search-field input:visible').first();
    await this.click(input, { dx: 0.3, after: 120 });
    await this.keys(text, { delay: 70 });
    await sleep(900);
  }

  async clearSearch() {
    const input = this.page.locator('.fi-ta-search-field input:visible').first();
    await input.fill('');
    await sleep(700);
  }

  modal() { return this.page.locator('.fi-modal-window:visible').last(); }

  async submit(name = 'Create') { // primary button of the open modal, else of the page form
    const m = this.modal();
    const scope = (await m.count()) ? m : this.page;
    // match the visible label too: forms with uploads also carry a hidden "Uploading file..." label
    const re = new RegExp(`^\\s*${esc(name)}\\s*$`);
    const b = scope.locator('button:visible').filter({ hasText: re })
      .or(scope.locator('button:visible').filter({ has: this.page.locator('.fi-btn-label:visible', { hasText: re }) })).last();
    // blur first: a blur-triggered Livewire update would disable the button mid-click
    await this.page.evaluate(() => document.activeElement?.blur());
    await sleep(250);
    await this.waitIdle();
    const before = this.page.url();
    const done = async (ms) => {
      const t = Date.now();
      while (Date.now() - t < ms) {
        if (this.page.url() !== before) return true;
        try { // the page may be navigating away mid-check
          if (inModal && !(await m.isVisible())) return true;
          if (await this.page.locator('.fi-no-notification:visible').count()) return true;
          if (await this.page.locator('.fi-fo-field-wrp-error-message:visible').count()) return true;
        } catch { return true; }
        await sleep(150);
      }
      return false;
    };
    const inModal = scope === m;
    for (let t = Date.now(); (await b.isDisabled()) && Date.now() - t < 15000;) await sleep(100); // Filament disables it while processing
    await this.click(b, { after: 0 });
    if (!(await done(8000))) {
      console.log(`  (submit "${name}": no response, clicking again)`);
      if (process.env.DEBUG) await this.page.screenshot({ path: path.join(WORK, 'submit-retry.png') });
      await b.click();
      await done(10000);
    }
    await this.settle();
    await sleep(400);
    const errors = await this.page.locator('.fi-fo-field-wrp-error-message:visible').allInnerTexts().catch(() => []);
    if (errors.length) throw new Error(`Form did not save: ${errors.join(' | ')}`);
  }

  row(text) { return this.page.locator('.fi-ta-row:visible').filter({ hasText: text }).first(); }

  async rowAction(text, action) {
    const b = this.row(text).locator('button:visible, a:visible').filter({ hasText: new RegExp(`^\\s*${esc(action)}\\s*$`) }).first();
    await this.click(b, { after: 0 });
    await this.settle();
  }

  // ---- spotlight & cards
  async highlight(target, ms = 2200, pad = 6) {
    const l = this.loc(target);
    await this.reveal(l);
    await l.evaluate((el, [ms, pad]) => {
      const r = el.getBoundingClientRect();
      const d = document.createElement('div'); d.className = '__tut_ring';
      Object.assign(d.style, { left: r.left + scrollX - pad + 'px', top: r.top + scrollY - pad + 'px', width: r.width + pad * 2 + 'px', height: r.height + pad * 2 + 'px' });
      document.body.appendChild(d);
      setTimeout(() => { d.style.opacity = 0; setTimeout(() => d.remove(), 400); }, ms);
    }, [ms, pad]);
  }

  async card({ kicker = '', title, sub = '', chips = [], foot = 'HealthApp Admin · Video tutorials' }) {
    await this.page.evaluate(({ kicker, title, sub, chips, foot }) => {
      document.getElementById('__tut_card')?.remove();
      const c = document.createElement('div'); c.id = '__tut_card';
      const e = (s) => String(s).replace(/[&<>]/g, (m) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;' }[m]));
      c.innerHTML = `<div class="k">${e(kicker)}</div><div class="t">${e(title)}</div>` +
        (sub ? `<div class="s">${e(sub)}</div>` : '') +
        (chips.length ? `<div class="chips">${chips.map((x) => `<span>${e(x)}</span>`).join('')}</div>` : '') +
        `<div class="bar"><b></b>${e(foot)}</div>`;
      document.documentElement.appendChild(c);
      const cur = document.getElementById('__tut_cursor'); if (cur) cur.style.opacity = 0;
      requestAnimationFrame(() => requestAnimationFrame(() => c.classList.add('on')));
    }, { kicker, title, sub, chips, foot });
    await sleep(500);
  }

  async uncard() {
    await this.page.evaluate(() => {
      const c = document.getElementById('__tut_card'); if (!c) return;
      c.classList.remove('on'); setTimeout(() => c.remove(), 500);
      const cur = document.getElementById('__tut_cursor'); if (cur) cur.style.opacity = 1;
    });
    await sleep(550);
  }

  async ref(n, title, note = 'Covered in detail in', ms = 4200) { // cross-reference chip
    await this.page.evaluate(({ n, title, note, ms }) => {
      document.getElementById('__tut_ref')?.remove();
      const r = document.createElement('div'); r.id = '__tut_ref';
      r.innerHTML = `<span class="n">▶ Video ${n}</span><span><small>${note}</small>${title}</span>`;
      document.documentElement.appendChild(r);
      requestAnimationFrame(() => requestAnimationFrame(() => r.classList.add('on')));
      setTimeout(() => { r.classList.remove('on'); setTimeout(() => r.remove(), 450); }, ms);
    }, { n, title, note, ms });
  }
}

export const APP = path.resolve(ROOT, '..', '..', '..');
export const artisan = (...args) => run('php', ['artisan', ...args], { cwd: APP });

// ---------------------------------------------------------------- login helper
// Sessions are cached per user: the panel throttles sign-in to 5 attempts / 10 minutes.
export async function login(page, email, password) {
  const file = path.join(ROOT, '.cache', `auth-${email.replace(/\W/g, '_')}.json`);
  if (fs.existsSync(file)) {
    await page.context().addCookies(JSON.parse(fs.readFileSync(file, 'utf8')));
    await page.goto(`${BASE}/admin`, { waitUntil: 'networkidle' });
    if (!page.url().includes('/login')) return;
  }
  await page.goto(`${BASE}/admin/login`, { waitUntil: 'networkidle' });
  await page.fill('input[type=email]', email);
  await page.fill('input[type=password]', password);
  await page.click('button[type=submit]');
  await page.waitForURL(/\/admin(\/)?$/, { timeout: 20000 });
  fs.writeFileSync(file, JSON.stringify(await page.context().cookies()));
}

// ---------------------------------------------------------------- record a video
export async function recordVideo(video) {
  const { id, slug, scenes } = video;
  const work = path.join(WORK, slug);
  fs.rmSync(work, { recursive: true, force: true });
  fs.mkdirSync(path.join(work, 'f'), { recursive: true });
  fs.mkdirSync(OUT, { recursive: true });

  console.log(`[${slug}] synthesising ${scenes.length} narration clips…`);
  const DRY = !!process.env.DRY; // DRY=1: run the actions only — no narration, capture or encoding
  const voiced = await pool(scenes, 4, (s) => (s.say ? tts(s.say) : { dur: 0, cues: [] }));
  // in a dry run, scenes don't wait for the voice, but each line reports action time vs voice length
  const voice = DRY ? voiced.map((v) => ({ ...v, dur: 0, real: v.dur })) : voiced;

  // HEADED=1 shows the browser window while recording (don't click inside it)
  const browser = await chromium.launch({ headless: !process.env.HEADED, args: ['--hide-scrollbars', '--force-color-profile=srgb', `--force-device-scale-factor=${SCALE}`, '--window-position=0,0'] });
  const ctx = await browser.newContext({ viewport: VIEW, deviceScaleFactor: SCALE, locale: 'en-US', timezoneId: 'Asia/Kolkata' });
  await ctx.addInitScript(OVERLAY_INIT);
  const page = await ctx.newPage();
  page.setDefaultTimeout(20000);
  const d = new Director(page, video);

  if (video.setup) await video.setup(page, d);
  else await login(page, 'admin@example.com', 'password');
  if (video.start) await d.goto(video.start);
  await page.mouse.move(d.mouse.x, d.mouse.y);

  // screencast
  const cdp = await ctx.newCDPSession(page);
  const live = process.env.LIVE ? startLive() : null; // LIVE=1: watch at http://127.0.0.1:8130
  const frames = [];
  let n = 0;
  cdp.on('Page.screencastFrame', async ({ data, metadata, sessionId }) => {
    const file = path.join(work, 'f', `${String(n++).padStart(6, '0')}.jpg`);
    const buf = Buffer.from(data, 'base64');
    fs.writeFileSync(file, buf);
    live?.frame(buf);
    frames.push({ file, ts: metadata.timestamp ?? now() });
    cdp.send('Page.screencastFrameAck', { sessionId }).catch(() => {});
  });
  if (DRY) frames.push({ ts: now() });
  else await cdp.send('Page.startScreencast', { format: 'jpeg', quality: 92, maxWidth: 1920, maxHeight: 1080, everyNthFrame: 1 });
  while (!frames.length) { await page.mouse.move(d.mouse.x + 1, d.mouse.y); await sleep(50); }
  const t0 = frames[0].ts;
  const clock = () => now() - t0;

  const timeline = [];
  live?.set({ video: `Video ${video.n}: ${video.title}`, scene: '', say: '', event: `recording video ${video.n}` });
  const cuts = []; // [from, to] stretches of dead air to drop from the final video
  try {
    for (const [i, s] of scenes.entries()) {
      const start = clock();
      live?.set({ scene: `scene ${i + 1} of ${scenes.length}`, say: s.say || '' });
      timeline.push({ start, ...voice[i] });
      if (s.do) await s.do(d);
      if (DRY) {
        const act = clock() - start, v = voice[i].real;
        console.log(`  dry ${i + 1}: action ${act.toFixed(1)}s / voice ${v.toFixed(1)}s${act > v + 0.4 ? `  <-- ${(act - v).toFixed(1)}s silent` : ''}`);
      }
      const target = start + voice[i].dur + (s.gap ?? SCENE_GAP);
      const left = target - clock();
      if (left > 0) await sleep(left * 1000);
      // a slow server response leaves silence after the narration: keep the click and the result, drop the wait
      if (-left > 3) cuts.push([target + 0.6, clock() - 1.4]);
      if (process.env.STOP && i + 1 >= +process.env.STOP) { // debug: halt after scene N with a screenshot
        await sleep(1500);
        await page.screenshot({ path: path.join(work, 'stop.png'), fullPage: true });
        console.log(`stopped after scene ${i + 1}: ${path.join(work, 'stop.png')}`);
        break;
      }
      process.stdout.write(`  scene ${i + 1}/${scenes.length} @${start.toFixed(1)}s (${voice[i].dur.toFixed(1)}s voice)${clock() > target + 0.5 ? `  [action overran by ${(clock() - target).toFixed(1)}s]` : ''}\n`);
    }
    await sleep(600);
  } catch (e) {
    await page.screenshot({ path: path.join(work, 'error.png') }).catch(() => {});
    throw e;
  } finally {
    await cdp.send('Page.stopScreencast').catch(() => {});
    await sleep(300);
    await browser.close();
  }
  const raw = clock();
  // retime everything onto the trimmed timeline
  const cutBefore = (t) => cuts.reduce((a, [f, to]) => a + (t > to ? to - f : t > f ? t - f : 0), 0);
  const map = (t) => t - cutBefore(t);
  const inCut = (t) => cuts.some(([f, to]) => t > f && t < to);
  const kept = frames.filter((f) => !inCut(f.ts - t0)).map((f) => ({ ...f, ts: t0 + map(f.ts - t0) }));
  const end = map(raw);
  if (cuts.length) console.log(`  trimmed ${(raw - end).toFixed(1)}s of dead air in ${cuts.length} place(s)`);
  if (!DRY) await mux(video, work, kept, t0, end, timeline.map((t) => ({ ...t, start: map(t.start) })));
  return { id, slug, duration: end };
}

async function mux(video, work, frames, t0, end, timeline) {
  const { slug } = video;
  // video: variable frame durations -> 30 fps CFR
  const lines = [];
  frames.forEach((f, i) => {
    const next = i + 1 < frames.length ? frames[i + 1].ts - t0 : end;
    lines.push(`file '${f.file.replace(/\\/g, '/')}'`, `duration ${Math.max(0.001, next - (f.ts - t0)).toFixed(4)}`);
  });
  lines.push(`file '${frames.at(-1).file.replace(/\\/g, '/')}'`);
  fs.writeFileSync(path.join(work, 'frames.txt'), lines.join('\n'));

  // narration: each clip delayed to its scene start
  const clips = timeline.filter((t) => t.mp3);
  const args = ['-y', '-f', 'concat', '-safe', '0', '-i', path.join(work, 'frames.txt')];
  clips.forEach((c) => args.push('-i', c.mp3));
  const filt = clips.map((c, i) => `[${i + 1}:a]adelay=${Math.round(c.start * 1000)}:all=1[a${i}]`).join(';') +
    `;${clips.map((_, i) => `[a${i}]`).join('')}amix=inputs=${clips.length}:normalize=0:dropout_transition=0,` +
    `apad,atrim=0:${end.toFixed(3)},afade=t=out:st=${Math.max(0, end - 0.6).toFixed(3)}:d=0.6,loudnorm=I=-16:TP=-1.5:LRA=9[aout]`;
  const vf = `scale=1920:1080:flags=lanczos,setsar=1,fps=30,format=yuv420p,fade=t=in:st=0:d=0.4,fade=t=out:st=${Math.max(0, end - 0.6).toFixed(3)}:d=0.6`;
  const mp4 = path.join(OUT, `${slug}.mp4`);
  args.push('-filter_complex', filt, '-map', '0:v', '-map', '[aout]', '-vf', vf,
    '-c:v', 'libx264', '-preset', 'slow', '-crf', '21', '-tune', 'stillimage', '-pix_fmt', 'yuv420p',
    '-c:a', 'aac', '-b:a', '160k', '-ar', '48000', '-movflags', '+faststart', '-t', end.toFixed(3), mp4);
  // -vf and -filter_complex cannot both be used: fold video filter into the graph
  const i = args.indexOf('-vf'); args.splice(i, 2);
  args[args.indexOf('-filter_complex') + 1] = `[0:v]${vf}[vout];` + filt;
  args[args.indexOf('0:v')] = '[vout]';
  globalThis.__tutLive?.set({ scene: "encoding the video file…", say: "" });
  console.log(`[${slug}] encoding ${frames.length} frames, ${end.toFixed(1)}s…`);
  await run('ffmpeg', args);

  // captions
  const fmt = (s) => new Date(Math.max(0, s) * 1000).toISOString().slice(11, 23);
  const vtt = ['WEBVTT', ''];
  for (const c of clips) for (const q of c.cues) vtt.push(`${fmt(c.start + q.start)} --> ${fmt(c.start + q.end)}`, q.text, '');
  fs.writeFileSync(path.join(OUT, `${slug}.vtt`), vtt.join('\n'));

  // poster from the first card
  await run('ffmpeg', ['-y', '-ss', '2.2', '-i', mp4, '-frames:v', '1', '-q:v', '3', '-vf', 'scale=960:-1', path.join(OUT, `${slug}.jpg`)]);
  fs.writeFileSync(path.join(OUT, `${slug}.json`), JSON.stringify({ slug, duration: end, scenes: timeline.map((t) => +t.start.toFixed(2)) }));
  fs.rmSync(path.join(work, 'f'), { recursive: true, force: true });
  console.log(`[${slug}] ✔ ${mp4}`);
}
