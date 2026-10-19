# Re-recording the tutorial videos

The eight videos in `public/tutorials/videos/` (live at `/tutorials`) are generated, not hand-recorded. A Playwright script drives the real
admin panel while a neural voice reads the narration, so after a UI change you can re-record a video in
a few minutes instead of re-shooting it.

## How it works

| File | Purpose |
|---|---|
| `videos/NN-*.mjs` | One script per video: a list of scenes, each with narration (`say`) and actions (`do`). |
| `engine.mjs` | Narration (edge-tts), cursor/highlight overlays, Filament form helpers, 1080p capture and ffmpeg mixing. |
| `series.mjs` | Video order, titles and the shared demo data (patient, project, volunteer…). |
| `db.mjs` | Database snapshots: before video N the demo DB is restored to the state video N-1 left it in. |
| `content.mjs` / `build-page.mjs` | Written docs and chapter titles; builds `public/tutorials/index.html`. |
| `start-sandbox-server.ps1` | Starts the app on port 8124 with Zoom disabled and mail written to the log. |

Each scene lasts as long as its narration, and its actions run while the narrator speaks, so
the videos play at real speed.

## Requirements

- Node 18+, Python 3 with `pip install edge-tts`, ffmpeg on `PATH`, MySQL client tools (XAMPP: `C:/xampp/mysql/bin`, override with `MYSQL_BIN`)
- `npm install` then `npx playwright install chromium` in this folder
- **A demo database.** Restores overwrite the whole database; `db.mjs` refuses to run unless the DB name contains `demo`, `test` or `local`.
- Internet access for the voice (edge-tts uses Microsoft's online neural voices; only the narration text is sent).

## Commands

```powershell
.\start-sandbox-server.ps1         # always use this: plain `php artisan serve` would use the real Zoom credentials
node run.mjs                       # record all 8 videos in order (~15 min)
node run.mjs 6                     # re-record only video 6 (needs the snapshot left by video 5)
node build-page.mjs                # rebuild public/tutorials/index.html (chapters, durations, captions)
```

Debugging a script without recording:

```powershell
$env:DRY=1; node run.mjs 6         # run the actions only: no voice, capture or encoding
$env:STOP=5; node run.mjs 6        # halt after scene 5 and save .cache/work/<video>/stop.png
```

Voice and speed: `$env:VOICE='en-GB-SoniaNeural'`, `$env:RATE='+0%'` (list voices with `edge-tts --list-voices`).

## Things that bit us (and are handled in the engine)

- **Sign-in throttle** (5 attempts / 10 min): sessions are cached in `.cache/auth-*.json`; video 1 clears the cache before its on-camera login.
- **Native `<select>`**: a real click opens an OS popup that swallows the next click, so the engine selects the option directly and only shows the click.
- **Buttons disabled while Livewire works**: `submit()` blurs the field, waits for the button to enable, and verifies the save (modal closed, redirect or toast).
- **FilePond lists can cover the next input**, so `type()` focuses the field explicitly if the click didn't reach it.
- **PowerShell deletes an env var assigned `''`**, so the sandbox blanks Zoom settings with a single space.
