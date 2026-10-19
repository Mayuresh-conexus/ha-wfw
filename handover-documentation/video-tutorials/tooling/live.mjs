// Live viewer: watch a recording as it happens at http://127.0.0.1:8130
// The recording itself stays headless at full 1080p; this just streams the captured frames.
import http from 'node:http';

const clients = new Set();
let last = null;
let status = { video: 'Starting…', scene: '', say: '', log: [] };

export function startLive(port = 8130) {
  if (globalThis.__tutLive) return globalThis.__tutLive;
  const server = http.createServer((req, res) => {
    if (req.url === '/stream') {
      res.writeHead(200, { 'Content-Type': 'multipart/x-mixed-replace; boundary=frame', 'Cache-Control': 'no-cache', Connection: 'keep-alive' });
      clients.add(res);
      if (last) push(res, last);
      req.on('close', () => clients.delete(res));
    } else if (req.url === '/status') {
      res.writeHead(200, { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-cache' });
      res.end(JSON.stringify(status));
    } else {
      res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
      res.end(PAGE);
    }
  });
  server.listen(port, '127.0.0.1');
  const push = (res, buf) => {
    res.write(`--frame\r\nContent-Type: image/jpeg\r\nContent-Length: ${buf.length}\r\n\r\n`);
    res.write(buf); res.write('\r\n');
  };
  globalThis.__tutLive = {
    frame(buf) { last = buf; for (const c of clients) push(c, buf); },
    set(patch) {
      status = { ...status, ...patch };
      if (patch.event) status.log = [`${new Date().toLocaleTimeString()}  ${patch.event}`, ...status.log].slice(0, 12);
    },
    close() { for (const c of clients) c.end(); server.close(); },
  };
  return globalThis.__tutLive;
}

const PAGE = `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Live Recording</title>
<style>
:root{--bg:#0b131b;--panel:#121d28;--ink:#e7eef5;--muted:#8fa2b4;--accent:#F98713;--line:#22313f}
body{margin:0;background:var(--bg);color:var(--ink);font:15px/1.5 Inter,ui-sans-serif,system-ui,"Segoe UI",sans-serif}
.top{display:flex;align-items:center;gap:12px;padding:12px 16px;border-bottom:1px solid var(--line)}
.dot{width:10px;height:10px;border-radius:50%;background:#e5484d;animation:b 1.2s infinite}@keyframes b{50%{opacity:.25}}
.top b{font-size:16px}.top span{color:var(--muted)}
main{display:grid;grid-template-columns:minmax(0,1fr) 320px;gap:16px;padding:16px}
@media(max-width:1000px){main{grid-template-columns:1fr}}
img{width:100%;aspect-ratio:16/9;background:#000;border-radius:10px;display:block}
.say{margin-top:12px;background:var(--panel);border-left:3px solid var(--accent);border-radius:8px;padding:12px 14px;min-height:48px}
.say small{display:block;color:var(--muted);font-size:12px;text-transform:uppercase;letter-spacing:.1em}
aside{background:var(--panel);border-radius:10px;padding:14px;font-size:13px;color:var(--muted);white-space:pre-wrap}
aside h3{margin:0 0 8px;color:var(--ink);font-size:14px}
</style></head><body>
<div class="top"><span class="dot"></span><b id="video">Waiting for recording…</b><span id="scene"></span></div>
<main><div><img src="/stream" alt="Live capture of the recording browser">
<div class="say"><small>Narration for this scene</small><span id="say"></span></div></div>
<aside><h3>Progress</h3><div id="log"></div></aside></main>
<script>
async function tick(){try{const s=await (await fetch('/status')).json();
video.textContent=s.video;scene.textContent=s.scene;say.textContent=s.say;log.textContent=s.log.join('\\n');}catch(e){}}
setInterval(tick,700);tick();
</script></body></html>`;
