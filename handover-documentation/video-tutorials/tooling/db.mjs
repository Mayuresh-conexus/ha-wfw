// Database snapshots so any single video can be re-recorded from the exact state it expects.
//   state-0.sql  = baseline before the series (taken automatically on first run)
//   state-N.sql  = database after video N finished recording
// Only ever point this at a demo database: restoring replaces the whole schema.
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { APP, artisan } from './engine.mjs';

const ROOT = path.dirname(new URL(import.meta.url).pathname).replace(/^\/(\w:)/, '$1');
const DIR = path.join(ROOT, '.cache', 'db');
const BIN = process.env.MYSQL_BIN || 'C:/xampp/mysql/bin';

const env = Object.fromEntries(fs.readFileSync(path.join(APP, '.env'), 'utf8').split(/\r?\n/)
  .map((l) => l.match(/^\s*([A-Z_]+)\s*=\s*"?([^"]*)"?\s*$/)).filter(Boolean).map((m) => [m[1], m[2]]));
const creds = [`-h${env.DB_HOST || '127.0.0.1'}`, `-P${env.DB_PORT || 3306}`, `-u${env.DB_USERNAME}`, ...(env.DB_PASSWORD ? [`-p${env.DB_PASSWORD}`] : [])];

if (!/demo|test|local/i.test(env.DB_DATABASE)) {
  throw new Error(`Refusing to snapshot/restore "${env.DB_DATABASE}": use a demo database for recording.`);
}

function pipe(cmd, args, { input, output } = {}) {
  return new Promise((resolve, reject) => {
    const p = spawn(path.join(BIN, cmd), args, { stdio: [input ? 'pipe' : 'ignore', output ? 'pipe' : 'ignore', 'pipe'] });
    let err = '';
    p.stderr.on('data', (b) => (err += b));
    if (input) { p.stdin.on('error', () => {}); fs.createReadStream(input).pipe(p.stdin); } // a failed mysql reports via exit code
    if (output) p.stdout.pipe(fs.createWriteStream(output));
    p.on('close', (c) => (c === 0 ? resolve() : reject(new Error(`${cmd}: ${err}`))));
  });
}

const file = (n) => path.join(DIR, `state-${n}.sql`);

export async function snapshot(n) {
  fs.mkdirSync(DIR, { recursive: true });
  await pipe('mysqldump.exe', [...creds, '--single-transaction', '--routines', env.DB_DATABASE], { output: file(n) });
}

export async function restoreBefore(n) {
  if (!fs.existsSync(file(0))) await snapshot(0);
  const prev = file(n - 1);
  if (!fs.existsSync(prev)) throw new Error(`No snapshot for the state before video ${n}. Record video ${n - 1} first.`);
  await pipe('mysql.exe', [...creds, env.DB_DATABASE], { input: prev });
  await artisan('cache:clear'); // dashboard figures + sign-in throttle
}
