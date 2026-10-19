// Builds ../index.html from the recorded videos (timings, captions) and content.mjs.
// Usage: node build-page.mjs
import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';
import { SERIES } from './series.mjs';
import { MODULES } from './content.mjs';

const ROOT = path.dirname(new URL(import.meta.url).pathname).replace(/^\/(\w:)/, '$1');
// the page is served by the app at /tutorials
const PUB = path.resolve(ROOT, '..', '..', '..', 'public', 'tutorials');
const VID = path.join(PUB, 'videos');
const OUT = path.join(PUB, 'index.html');
const e = (s) => String(s).replace(/[&<>"]/g, (m) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[m]));
const mmss = (t) => `${Math.floor(t / 60)}:${String(Math.floor(t % 60)).padStart(2, '0')}`;

const git = (cmd) => { try { return execSync(cmd, { cwd: ROOT }).toString().trim(); } catch { return ''; } };
const branch = git('git rev-parse --abbrev-ref HEAD');
const commit = git('git rev-parse --short HEAD');

const parseVtt = (src) => src.replace(/\r/g, '').split(/\n\n+/).map((b) => {
  const m = b.match(/(\d+):(\d+):(\d+\.\d+)\s*-->\s*(\d+):(\d+):(\d+\.\d+)\n([\s\S]+)/);
  return m && [+m[1] * 3600 + +m[2] * 60 + +m[3], +m[4] * 3600 + +m[5] * 60 + +m[6], m[7].trim()];
}).filter(Boolean);

const vids = SERIES.map((s) => {
  const meta = JSON.parse(fs.readFileSync(path.join(VID, `${s.slug}.json`), 'utf8'));
  const cues = parseVtt(fs.readFileSync(path.join(VID, `${s.slug}.vtt`), 'utf8'));
  const recorded = fs.statSync(path.join(VID, `${s.slug}.mp4`)).mtime;
  return { ...s, ...MODULES[s.n], duration: meta.duration, starts: meta.scenes, cues, recorded };
});
const total = vids.reduce((a, v) => a + v.duration, 0);
const verified = new Date(Math.max(...vids.map((v) => v.recorded))).toLocaleDateString('en-GB', { day: 'numeric', month: 'long', year: 'numeric' });

const flow = [[2, 3, 4, 5], [6, 7, 8]];
const flowHtml = flow.map((row) => `<div class="flow-row">${row.map((n, i) => {
  const v = vids.find((x) => x.n === n);
  return `${i ? '<span class="arrow" aria-hidden="true">→</span>' : ''}<a class="node" href="#v${n}"><span class="num">${n}</span><span>${e(v.short)}</span></a>`;
}).join('')}</div>`).join('');

const section = (v) => `
<section class="module" id="v${v.n}" data-n="${v.n}">
  <header class="mod-head">
    <span class="badge">Video ${v.n}</span>
    <h2>${e(v.title)}</h2>
    <span class="len">${mmss(v.duration)}</span>
    <span class="watched" hidden>✓ Watched</span>
  </header>
  <p class="summary">${v.summary}</p>
  <div class="mod-grid">
    <div class="player">
      <video controls preload="metadata" playsinline poster="videos/${v.slug}.jpg" data-n="${v.n}">
        <source src="videos/${v.slug}.mp4" type="video/mp4">
      </video>
      <ol class="chapters">${(v.chapters || []).map(([i, t]) => `<li><button data-t="${v.starts[i] ?? 0}"><span class="ts">${mmss(v.starts[i] ?? 0)}</span>${e(t)}</button></li>`).join('')}</ol>
    </div>
    <div class="doc">
      <h3>Steps</h3>
      <ol class="steps">${v.steps.map((s) => `<li>${s}</li>`).join('')}</ol>
      ${v.table ? `<table><thead><tr>${v.table.head.map((h) => `<th>${e(h)}</th>`).join('')}</tr></thead><tbody>${v.table.rows.map((r) => `<tr><td>${e(r[0])}</td><td>${e(r[1])}</td></tr>`).join('')}</tbody></table>` : ''}
      ${(v.tips || []).map(([t, b]) => `<div class="tip"><b>${e(t)}</b><p>${b}</p></div>`).join('')}
      ${v.links ? `<h3>Connects to</h3><ul class="links">${v.links.map(([n, why]) => `<li><a href="#v${n}"><span class="num">${n}</span>${e(SERIES.find((s) => s.n === n).short)}</a><span>${e(why)}</span></li>`).join('')}</ul>` : ''}
    </div>
  </div>
</section>`;

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>HealthApp Video Tutorials</title>
<script>/* served at /tutorials: make sure relative video paths resolve under /tutorials/ */
if (location.protocol !== 'file:' && !location.pathname.endsWith('/') && !location.pathname.endsWith('.html')) location.replace(location.pathname + '/' + location.search + location.hash);</script>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
:root{--bg:#f6f8fa;--surface:#fff;--ink:#0f1c2a;--muted:#5b6b7b;--line:#e3e8ee;--brand:#093E62;--brand-ink:#fff;--accent:#F98713;--accent-soft:#fff3e6;--tip:#f1f6fa;--code:#eef2f6}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){--bg:#0c141c;--surface:#131e29;--ink:#e6edf3;--muted:#93a4b5;--line:#243444;--brand:#5aa7dc;--brand-ink:#06121c;--accent:#F9A54A;--accent-soft:#2a1d0f;--tip:#17263a;--code:#1b2b3b}}
:root[data-theme="dark"]{--bg:#0c141c;--surface:#131e29;--ink:#e6edf3;--muted:#93a4b5;--line:#243444;--brand:#5aa7dc;--brand-ink:#06121c;--accent:#F9A54A;--accent-soft:#2a1d0f;--tip:#17263a;--code:#1b2b3b}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.6 Inter,ui-sans-serif,system-ui,-apple-system,"Segoe UI",sans-serif}
a{color:var(--brand)}
code{background:var(--code);padding:1px 6px;border-radius:5px;font-size:.88em;overflow-wrap:anywhere}
.wrap{max-width:1180px;margin:0 auto;padding:0 16px}
.hero{background:linear-gradient(135deg,#062a43,#093E62 60%,#0d4f7c);color:#fff;padding:56px 0 44px}
.hero .k{color:#F9A54A;text-transform:uppercase;letter-spacing:.16em;font-size:13px;font-weight:600}
.hero h1{font-size:clamp(30px,5vw,46px);line-height:1.1;margin:10px 0 12px;letter-spacing:-.02em}
.hero p{max-width:720px;color:rgba(255,255,255,.82);margin:0}
.meta{display:flex;flex-wrap:wrap;gap:8px;margin-top:22px}
.meta span{border:1px solid rgba(255,255,255,.25);border-radius:999px;padding:5px 12px;font-size:14px;color:rgba(255,255,255,.9)}
.progress{margin-top:18px;font-size:14px;color:rgba(255,255,255,.8)}
.card{background:var(--surface);border:1px solid var(--line);border-radius:16px;padding:22px;margin:24px 0}
.card h2{margin:0 0 6px;font-size:20px}
.card .lead{color:var(--muted);margin:0 0 16px}
.flow-row{display:flex;flex-wrap:wrap;align-items:center;gap:8px;margin:10px 0}
.node{display:inline-flex;align-items:center;gap:10px;text-decoration:none;color:var(--ink);background:var(--bg);border:1px solid var(--line);border-radius:12px;padding:9px 14px;font-weight:500}
.node:hover{border-color:var(--accent)}
.num{display:inline-grid;place-items:center;min-width:26px;height:26px;border-radius:8px;background:var(--brand);color:var(--brand-ink);font-weight:700;font-size:13px}
.arrow{color:var(--muted)}
.start{margin-top:6px;color:var(--muted);font-size:14px}
.module{background:var(--surface);border:1px solid var(--line);border-radius:18px;padding:24px;margin:24px 0;scroll-margin-top:16px}
.mod-head{display:flex;flex-wrap:wrap;align-items:center;gap:12px}
.mod-head h2{margin:0;font-size:24px;letter-spacing:-.01em;flex:1 1 auto}
.badge{background:var(--accent-soft);color:var(--accent);font-weight:700;font-size:13px;border-radius:8px;padding:4px 10px}
.len{color:var(--muted);font-size:14px}
.watched{color:#1f8a4c;font-size:14px;font-weight:600}
.summary{color:var(--muted);margin:8px 0 18px}
.mod-grid{display:grid;grid-template-columns:minmax(0,1.35fr) minmax(0,1fr);gap:28px}
@media (max-width:900px){.mod-grid{grid-template-columns:1fr}}
video{width:100%;aspect-ratio:16/9;border-radius:12px;background:#000;display:block}
.chapters{list-style:none;padding:0;margin:12px 0 0;display:flex;flex-wrap:wrap;gap:6px}
.chapters button{font:inherit;font-size:14px;color:var(--ink);background:var(--bg);border:1px solid var(--line);border-radius:999px;padding:5px 12px 5px 6px;cursor:pointer;display:inline-flex;gap:8px;align-items:center}
.chapters button:hover{border-color:var(--accent)}
.chapters .ts{font-variant-numeric:tabular-nums;font-size:12px;background:var(--surface);border-radius:999px;padding:1px 7px;color:var(--muted)}
.doc h3{font-size:13px;text-transform:uppercase;letter-spacing:.12em;color:var(--muted);margin:0 0 10px}
.doc h3:not(:first-child){margin-top:22px}
.steps{padding-left:22px;margin:0}
.steps li{margin:0 0 8px}
table{width:100%;border-collapse:collapse;margin:16px 0;font-size:14px}
th,td{text-align:left;padding:8px 10px;border-bottom:1px solid var(--line);vertical-align:top}
th{color:var(--muted);font-weight:600}
td:first-child{font-weight:600;white-space:nowrap}
@media (max-width:520px){td:first-child{white-space:normal}}
.tip{background:var(--tip);border-left:3px solid var(--accent);border-radius:8px;padding:10px 14px;margin:12px 0}
.tip p{margin:4px 0 0;font-size:15px}
.links{list-style:none;padding:0;margin:0}
.links li{display:flex;gap:10px;align-items:baseline;flex-wrap:wrap;margin:6px 0}
.links a{display:inline-flex;gap:8px;align-items:center;font-weight:600;text-decoration:none}
.links span:last-child{color:var(--muted);font-size:14px}
footer{color:var(--muted);font-size:14px;padding:10px 0 50px}
.theme{position:absolute;top:16px;right:16px;background:rgba(255,255,255,.12);color:#fff;border:1px solid rgba(255,255,255,.25);border-radius:999px;padding:6px 12px;font:inherit;font-size:13px;cursor:pointer}
.hero{position:relative}
</style>
</head>
<body>
<header class="hero">
  <button class="theme" id="theme" type="button">Theme</button>
  <div class="wrap">
    <div class="k">HealthApp Admin · Team handover</div>
    <h1>Video tutorials</h1>
    <p>Eight short narrated walkthroughs, one per module, each paired with a written quick reference. Watch them in order: each video builds on data created in the one before.</p>
    <div class="meta">
      <span>${vids.length} videos</span><span>${Math.round(total / 60)} minutes in total</span>
      <span>Verified ${e(verified)}</span>${branch ? `<span>${e(branch)} @ ${e(commit)}</span>` : ''}
    </div>
    <div class="progress" id="progress"></div>
  </div>
</header>
<main class="wrap">
  <div class="card">
    <h2>How the modules connect</h2>
    <p class="lead">Set-up flows left to right: people first, then where they work, then what they record. Start with <a href="#v1">Video 1 · Welcome &amp; tour</a>.</p>
    ${flowHtml}
    <p class="start">Every step on this page was performed in the real application while the videos were recorded, using a demo database.</p>
  </div>
  ${vids.map(section).join('\n')}
</main>
<footer class="wrap">
  Videos were recorded automatically with Playwright and narrated with a neural voice. To re-record after UI changes, see <code>handover-documentation/video-tutorials/tooling/README.md</code>.
</footer>
<script>
const CUES = ${JSON.stringify(Object.fromEntries(vids.map((v) => [v.n, v.cues])))};
const store = { get(k) { try { return JSON.parse(localStorage.getItem(k)); } catch { return null; } }, set(k, v) { try { localStorage.setItem(k, JSON.stringify(v)); } catch {} } };
const watched = new Set(store.get('ha-tut-watched') || []);
function paintProgress() {
  document.querySelectorAll('.module[data-n]').forEach((m) => { m.querySelector('.watched').hidden = !watched.has(+m.dataset.n); });
  document.getElementById('progress').textContent = watched.size ? watched.size + ' of ${vids.length} watched on this device' : '';
}
document.querySelectorAll('video').forEach((v) => {
  const n = +v.dataset.n;
  // captions are attached in JS so they also work when the page is opened straight from disk
  const add = () => { const tr = v.addTextTrack('captions', 'English', 'en'); (CUES[n] || []).forEach(([a, b, t]) => tr.addCue(new VTTCue(a, b, t))); tr.mode = 'showing'; };
  if (v.readyState >= 1) add(); else v.addEventListener('loadedmetadata', add, { once: true });
  v.addEventListener('play', () => document.querySelectorAll('video').forEach((o) => { if (o !== v) o.pause(); }));
  v.addEventListener('ended', () => { watched.add(n); store.set('ha-tut-watched', [...watched]); paintProgress(); });
});
document.querySelectorAll('.chapters button').forEach((b) => b.addEventListener('click', () => {
  const v = b.closest('.player').querySelector('video');
  v.currentTime = +b.dataset.t; v.play();
}));
const root = document.documentElement, saved = store.get('ha-tut-theme');
if (saved) root.dataset.theme = saved;
document.getElementById('theme').addEventListener('click', () => {
  const dark = root.dataset.theme ? root.dataset.theme === 'dark' : matchMedia('(prefers-color-scheme: dark)').matches;
  root.dataset.theme = dark ? 'light' : 'dark'; store.set('ha-tut-theme', root.dataset.theme);
});
paintProgress();
</script>
</body>
</html>`;

fs.writeFileSync(OUT, html);
console.log(`✔ ${OUT}  (${vids.length} videos, ${mmss(total)})`);
