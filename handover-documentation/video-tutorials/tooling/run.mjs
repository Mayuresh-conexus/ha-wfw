// Usage: node run.mjs            -> record every video in order
//        node run.mjs 3 4        -> re-record only videos 3 and 4
// Before each video the demo database is restored to the state the previous video left it in,
// and after each video a new snapshot is taken (see db.mjs).
import fs from 'node:fs';
import { recordVideo } from './engine.mjs';
import { restoreBefore, snapshot } from './db.mjs';
import { SERIES } from './series.mjs';
import { startLive } from './live.mjs';

const live = process.env.LIVE ? startLive() : null;
if (live) console.log('Live viewer: http://127.0.0.1:8130');

const pick = process.argv.slice(2).map(Number);
const list = SERIES.filter((s) => !pick.length || pick.includes(s.n));
for (const s of list) {
  if (!fs.existsSync(new URL(`./videos/${s.slug}.mjs`, import.meta.url))) { console.log(`skip ${s.slug} (no script yet)`); continue; }
  const { default: video } = await import(`./videos/${s.slug}.mjs`);
  let res;
  for (let attempt = 1; ; attempt++) { // an occasional UI timeout shouldn't sink a full run
    await restoreBefore(s.n);
    try { res = await recordVideo(video); break; } catch (e) {
      if (attempt >= 2) throw e;
      live?.set({ event: `video ${s.n} hit a timeout, retrying` });
      console.log(`! ${s.slug} failed (${e.message.split('\n')[0]}), retrying once`);
    }
  }
  await snapshot(s.n);
  console.log(`✔ ${s.slug}  ${res.duration.toFixed(1)}s`);
  live?.set({ event: `✔ video ${s.n} saved (${Math.floor(res.duration / 60)}m ${Math.round(res.duration % 60)}s)` });
}
if (live) { live.set({ video: 'All videos recorded ✔', scene: '', say: '', event: 'done' }); await new Promise((r) => setTimeout(r, 20000)); live.close(); }
