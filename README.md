<h1 align="center">🧩 Riddle Studio</h1>

<p align="center">
  <b>A free Claude Code skill that invents a brand-new logic riddle, proves it has exactly one answer,<br>and animates it as a 45–60 second vertical Short.</b>
</p>

<p align="center">
  <img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-green.svg">
  <img alt="Python 3.10+" src="https://img.shields.io/badge/python-3.10%2B-blue.svg">
  <img alt="Claude Code skill" src="https://img.shields.io/badge/Claude%20Code-skill-D97757.svg">
  <img alt="CPU only" src="https://img.shields.io/badge/GPU-not%20needed-lightgrey.svg">
  <img alt="Output 1080x1920" src="https://img.shields.io/badge/output-1080%C3%971920%20%2B%207%3A8-purple.svg">
</p>

<p align="center">
  <a href="#installation">Install</a> ·
  <a href="#quick-start-make-a-video">Quick start</a> ·
  <a href="#the-pipeline-step-by-step">Pipeline</a> ·
  <a href="#command-reference">Commands</a> ·
  <a href="#hindi-quick-guide">हिंदी गाइड</a> ·
  <a href="#faq">FAQ</a>
</p>

<p align="center">
  <img src="docs/demo.gif" width="260" alt="Demo: the stolen moon gem riddle, rendered with this repo">
  <br>
  <sub><i>"The stolen moon gem riddle" (40 s), rendered end to end with this repo: voice, captions, countdown and reveal.</i></sub>
</p>

---

Say **"make a riddle video"** to Claude Code. Claude:

1. writes three candidate riddles, picks the best, and turns it into a small Python model;
2. **proves** it: a checker tries every possible world and passes only if exactly one answer survives;
3. writes the voice-over script in the "can you solve it?" format (stakes, clues, *pause now*, step-by-step solution, punchline);
4. records the narration with a free local voice (Kokoro-82M) and times every word (faster-whisper);
5. draws every frame in code on an HTML canvas, using famous **public-domain** characters (the Hatter, the Cheshire Cat and the Queen of Hearts by default);
6. synthesizes the music and sound effects, burns in captions, and encodes a 1080×1920 master plus a 7:8 X cut under 10 MB;
7. checks the result: a contact sheet, clue timing, the countdown, loudness and file size.

No footage, stock art, AI images, AI video or downloaded music: every frame is drawn in code and every sound is synthesized. No API keys, accounts or paid tools, and no graphics card needed.

<p align="center">
  <img src="examples/wonderland_cover_9x16.jpg" width="23%" alt="Wonderland riddle cover">
  <img src="examples/sinking_temple_cover_9x16.jpg" width="23%" alt="Sinking temple riddle cover">
  <img src="examples/moon_gem_cover_9x16.jpg" width="23%" alt="Moon gem riddle cover">
  <img src="examples/sinking_temple_cover_7x8.jpg" width="26%" alt="Sinking temple 7:8 X cover">
</p>

---

## Contents

- [What you get](#what-you-get)
- [Requirements](#requirements)
- [Installation](#installation)
- [Quick start: make a video](#quick-start-make-a-video)
- [The pipeline step by step](#the-pipeline-step-by-step)
- [Command reference](#command-reference)
- [Casts and worlds](#casts-and-worlds)
- [Repository layout](#repository-layout)
- [Configuration](#configuration)
- [Troubleshooting](#troubleshooting)
- [Timing](#timing)
- [FAQ](#faq)
- [Hindi quick guide](#hindi-quick-guide)
- [License and credits](#license-and-credits)

---

## What you get

For each Short, in its own folder:

| File | What it is |
|---|---|
| `out/<slug>_9x16.mp4` | 1080×1920, 30 fps, about −12 LUFS: YouTube Shorts, Instagram Reels, TikTok |
| `out/<slug>_x_7x8.mp4` | 1008×1152 for X (Twitter), drawn natively at 7:8 (not cropped), about −14 LUFS, under 10 MB |
| `out/<slug>_cover_9x16.jpg`, `out/<slug>_cover_7x8.jpg` | Covers / thumbnails |
| `riddle/proof.md` | Every possible world, the one that survives, and the trap answer |
| `qa/report.md`, `qa/sheet_*.jpg`, `qa/tiles.md` | Automatic checks and a contact sheet (a frame every 0.5 s) |

---

## Requirements

- **Claude Code** (included with a Claude Pro or Max subscription).
- **Python 3.10 or newer** ([python.org](https://www.python.org/downloads/)).
- **A Chromium browser**: Google Chrome, Microsoft Edge or Chromium. If none is installed, setup installs Playwright's free Chromium.
- About **500 MB of disk** and internet access **once** for setup. After that everything runs offline.
- Any normal CPU. A 6-core computer renders a 55-second Short in about 10 minutes.

Setup installs these into `~/.cache/riddle-studio` (shared by every Short you make):

| Tool | Used for | License |
|---|---|---|
| Python venv with `numpy`, `pillow`, `imageio-ffmpeg`, `kokoro-onnx`, `soundfile`, `faster-whisper`, `websockets` | Everything | various open source |
| Kokoro-82M (`kokoro-v1.0.onnx`, `voices-v1.0.bin`, ~350 MB) | The voice-over | Apache-2.0 |
| faster-whisper `base.en` (~145 MB) | Word-level timing of the voice | MIT |
| ffmpeg (via `imageio-ffmpeg`) | Encoding and audio mixing | LGPL/GPL |
| Nunito, Amatic SC, IM Fell English SC | Captions and lettering | SIL OFL 1.1 |

---

## Installation

### Option A: one command (Linux / macOS)

```bash
git clone https://github.com/VCbro/RiddleStudio.git
```

```bash
cd RiddleStudio && ./install.sh
```

`install.sh` links the skill into `~/.claude/skills/riddle-studio` and runs `riddle-studio/scripts/setup.py`. It ends by printing a line such as:

```
PY=/home/you/.cache/riddle-studio/venv/bin/python
```

That is the Python to run every script with. Check the install at any time:

```bash
./install.sh --check
```

Expected output:

```
venv + packages  ok
ffmpeg           ok
kokoro voice     ok
whisper base.en  ok
fonts            ok
browser          ok
```

### Option B: manual (any OS, including Windows)

1. Copy (or symlink) the `riddle-studio` folder into your Claude skills folder:
   - Linux / macOS: `~/.claude/skills/riddle-studio`
   - Windows: `C:\Users\<you>\.claude\skills\riddle-studio`
2. Run the installer once:

   ```bash
   python riddle-studio/scripts/setup.py
   ```

   On Windows keep the tools folder short, because pip fails past 260 characters:

   ```bat
   set RIDDLE_STUDIO_HOME=C:\riddle-studio
   ```

### Option C: use it right inside this repo

This repository already contains `.claude/skills/riddle-studio` (a link to `riddle-studio/`), so opening Claude Code **in this folder** loads the skill with no copying. You still need to run setup once.

---

## Quick start: make a video

1. Make an empty folder and open Claude Code in it (or use `shorts/<name>` inside this repo; `shorts/` is git-ignored).
2. Say **"make a riddle video"**, or type `/riddle-studio`. Add a cast (Wonderland is ready), a difficulty (easy / medium / hard), or just "you pick".
3. **Checkpoint 1:** Claude shows the riddle, the answer and the trap. Say "go" or give notes.
4. **Checkpoint 2:** Claude shows three key frames (the hook, a clue close-up and the board). Say "go" or give notes.
5. Claude renders, mixes, checks and delivers the files listed above.

When you post it, ask the question in the caption ("can you solve it before the timer hits 0?") and **keep the answer out of the caption**: the replies fill up with guesses.

---

## The pipeline step by step

In the commands below, `PY` is the Python that setup printed and `SKILL` is the skill folder (for example `~/.claude/skills/riddle-studio`). Run them inside the Short's folder. Claude runs all of this for you; this section is for people who want to understand or drive it by hand.

### 0. Start a folder

```bash
$PY $SKILL/scripts/new_short.py my_short --slug tea_party --title "Can you solve the|tea party riddle?" --world wonderland
```

This creates `riddle/model.py`, `riddle/notes.md`, `script.json` (a skeleton in the format's shape), `scenes/scenes.js` (the chosen world's starter scenes) and the `build/`, `out/` and `qa/` folders.

### 1. Invent and prove the riddle

Write the riddle in `riddle/model.py`: every unknown goes in `worlds()` (including who lies), and every sentence of the riddle becomes a check in `rules()`.

```bash
$PY $SKILL/scripts/prove.py --show
```

It must print `PASS: exactly one answer`. If not, change the riddle, never the checker.

### 2. Write the script

Edit `script.json`: 100–170 words, numbers written as words in `say`, captions cut into 2–4-word chunks with `|`, and a `"pause": 3.6` after "Pause now and solve it yourself."

```bash
$PY $SKILL/scripts/check_script.py
```

### 3. Record the voice

```bash
$PY $SKILL/scripts/narrate.py
```

This writes `build/vo.wav` and `build/timing.json` (every word timed). To use your own recording instead:

```bash
$PY $SKILL/scripts/import_voice.py --audio take.m4a
```

### 4. Plan the shots

Write `shots.json` (copy the shape of `riddle-studio/examples/sinking_temple/shots.json`), then:

```bash
$PY $SKILL/scripts/plan.py
```

### 5. Draw the scenes and preview stills

Edit `scenes/scenes.js` (`CLAIM`, `LABEL`, `RULE`, `QUESTION`, `room()` and one function per shot), then render one frame per shot to `build/stills/sheet.jpg`:

```bash
$PY $SKILL/renderer/render.py stills --at 0.85
```

```bash
$PY $SKILL/renderer/render.py stills --size 1008x1152 --at 0.85
```

### 6. Render, mix and encode

```bash
$PY $SKILL/renderer/render.py frames --workers 6
```

```bash
$PY $SKILL/renderer/render.py frames --size 1008x1152 --out frames_x --workers 6
```

```bash
$PY $SKILL/scripts/sound.py
```

```bash
$PY $SKILL/scripts/encode.py
```

Finished frames are cached and kept while `scenes.js`, the plan and the renderer stay unchanged. `encode.py --x-only` re-encodes only the X cut.

### 7. Check

```bash
$PY $SKILL/scripts/check.py
```

This writes `qa/report.md` and contact sheets `qa/sheet_*.jpg`. Claude reviews every tile in `qa/tiles.md` and fixes anything marked FAIL or BAD before delivering.

Example report from the moon gem test run in this repo:

| check | result |
|---|---|
| 9:16 master | PASS: 1080×1920, 30 fps, 40.2 s, 28 MB |
| 9:16 loudness | PASS: −12.8 LUFS, true peak −2.4 dBFS |
| X cut | PASS: 1008×1152, 30 fps, 9.1 MB (cap 10 MB) |
| X loudness | PASS: −14.7 LUFS, true peak −4.3 dBFS |
| Length and pace | PASS: 102 words, 152 words a minute |
| Frame count, flicker, unplanned jumps | PASS |

<p align="center"><img src="docs/qa_sheet_example.jpg" width="80%" alt="Example QA contact sheet"></p>

---

## Command reference

| Script | Purpose |
|---|---|
| `scripts/setup.py [--project DIR] [--check]` | Install or verify the tools; `--project` also creates `build/ out/ qa/` |
| `scripts/new_short.py <folder> --slug S [--title T] [--world wonderland\|temple]` | Start a new Short folder |
| `scripts/prove.py [--show]` | Try every possible world; PASS only with exactly one answer; writes `riddle/proof.md` |
| `scripts/check_script.py` | Check `script.json` against the format (length, chunks, digits, punchline...) |
| `scripts/narrate.py` | Kokoro voice-over plus word timing → `build/vo.wav`, `build/timing.json` |
| `scripts/import_voice.py --audio FILE` | Use your own recording instead of Kokoro |
| `scripts/plan.py` | `shots.json` + timing → `build/plan.json`, `build/sound.json` |
| `renderer/render.py stills [--at 0.85] [--size WxH] [--shots 0,4] [--frames 640,700]` | Preview frames → `build/stills/sheet.jpg` |
| `renderer/render.py frames [--workers N] [--size WxH] [--out DIR]` | Render every frame (headless Chrome, CPU only) |
| `scripts/sound.py` | Synthesized music bed, ambience and effects |
| `scripts/encode.py [--x-only]` | Burn captions and encode both cuts plus covers |
| `scripts/check.py` | QA report and contact sheets |

All scripts take `--project DIR` to work on a folder other than the current one.

---

## Casts and worlds

The riddle is logic; the cast is the hook. **Only public-domain characters are used, drawn as their original books show them**: never a film, TV or game version, never a modern owned character, never a real person.

| World | Cast | Place |
|---|---|---|
| `wonderland` (default, bright) | The Hatter, the Cheshire Cat, the Queen of Hearts (Tenniel, 1865) | A sunny hall of doors and a pool of tears |
| `temple` (dark night look) | Three hooded metal guardians: gold, silver, bronze | A flooded stone temple at night |

Other safe casts Claude can build from the Wonderland scenes: **Oz** (Denslow's pictures, silver shoes), **Greek gods**, **Dracula / Frankenstein / Jekyll & Hyde** (book descriptions), **Sherlock Holmes** (Paget's illustrations), **King Arthur**, **Robin Hood**, **Pinocchio**. See `riddle-studio/reference/casts.md` for the details and the list of casts to avoid.

---

## Repository layout

```
RiddleStudio/
├── README.md                     this file
├── LICENSE                       MIT
├── install.sh                    one-command installer (Linux / macOS)
├── .claude/skills/riddle-studio  link so Claude Code loads the skill in this repo
├── examples/                     cover images from the three example Shorts
├── docs/                         demo GIF and an example QA contact sheet
└── riddle-studio/                the skill itself
    ├── SKILL.md                  the steps and rules Claude follows
    ├── reference/
    │   ├── style.md              the format, the look, the sound, what makes a good riddle
    │   ├── casts.md              worlds, the public-domain rule, safe casts
    │   └── scenes.md             every drawing call and the shot patterns
    ├── renderer/
    │   ├── paint.js              canvas library: light, stone, doors, water, characters, lettering, clock, transitions
    │   ├── render.py             headless Chrome renderer, frame by frame, parallel workers
    │   └── README.md
    ├── scripts/                  setup, new_short, prove, check_script, narrate, import_voice,
    │                             plan, sound, encode, check, _common
    ├── fonts/                    Baloo 2, Amatic SC, IM Fell English SC, Nunito (SIL OFL)
    └── examples/
        ├── wonderland/           "Can you solve the Wonderland riddle?" (56 s, 18 shots)
        ├── sinking_temple/       the same riddle in the temple world
        └── moon_gem/             "the stolen moon gem riddle" (40 s, 14 shots)
```

Each example holds `riddle/model.py` and `riddle/proof.md`, `script.json`, `shots.json` and `scenes/scenes.js`.

### Try an example end to end

```bash
cp -r riddle-studio/examples/moon_gem shorts/moon_gem && cd shorts/moon_gem
```

Then run steps 1, 3, 4 and 6 above (`prove.py`, `narrate.py`, `plan.py`, the renders, `sound.py`, `encode.py`). The finished videos land in `shorts/moon_gem/out/`.

---

## Configuration

| Variable | Default | Meaning |
|---|---|---|
| `window.LETTERING` (in `scenes.js`) | `"hand"` | On-screen lettering: `"bold"` = Baloo 2 ExtraBold with a 3D edge (recommended, also has Hindi letters), `"fell"` = old storybook print, `"hand"` = Amatic SC |
| `render.py --size 1440x2560 --out frames` | 1080×1920 | Render the master in 2K for a sharper YouTube stream |
| `RIDDLE_STUDIO_HOME` | `~/.cache/riddle-studio` | Where the venv, models, fonts and `env.json` live |
| `HF_HUB_DISABLE_XET` | `1` in `install.sh` | Download the timing model over plain HTTPS (works behind strict proxies) |
| `PYTHON` | `python3` | Python used by `install.sh` to run setup |

`setup.py` writes `$RIDDLE_STUDIO_HOME/env.json` with the paths of Python, ffmpeg, the browser, the models and the fonts; every script reads it.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `The tools aren't set up yet` | Run `./install.sh` or `python riddle-studio/scripts/setup.py` |
| `whisper base.en MISSING`, or a 403 from huggingface.co | The network blocks Hugging Face. Allow `huggingface.co` and its CDN hosts (for example `us.aws.cdn.hf.co`), then run setup again with `HF_HUB_DISABLE_XET=1` |
| `browser NOT found` | Install Google Chrome, or let setup install Playwright's Chromium, then run setup again |
| pip fails on Windows with long paths | `set RIDDLE_STUDIO_HOME=C:\riddle-studio` and run setup again |
| pip can't build packages on a very new Python | Install Python 3.12 and run setup with it |
| `prove.py` FAILs | The riddle has zero or several answers: change a clue, never the checker |
| The voice reads numbers wrong | Write "twenty-four" in `say`, put digits in `show` |
| `show` and `say` mismatch | Captions need exactly one word per spoken word |
| A clue appears before its word | Fix the cue in `shots.json` (`"word#2"` for the second time it's said) |
| X cut over 10 MB | `encode.py --x-only` after simplifying busy shots, or shorten the Short |

---

## Timing

Measured on a 6-core desktop CPU with no GPU, for a 55-second, 18-shot Short:

| Step | Time |
|---|---|
| Setup (first time only) | 1–5 min |
| Riddle and proof | 20–40 min |
| Script, voice and shot plan | 20–30 min (under 2 min machine time) |
| Style board and scenes | 1.5–2 h of Claude's work |
| Full render | ~11 min (9:16) + ~7 min (7:8), 6 workers |
| Sound, encode, check | ~3 min |
| Tile review and fixes | 20–30 min |
| **Total** | **about 3–4 hours, almost all Claude's work** |

---

## FAQ

**Do I need an API key or a paid service?**
No. You only need a Claude subscription that includes Claude Code. The voice, timing model, fonts, ffmpeg and browser are all free and run locally.

**Do I need a GPU?**
No. Frames are drawn by headless Chrome on the CPU. More cores means a faster render (`--workers N`).

**Can I use my own riddle?**
Yes. Tell Claude the riddle. It still writes it as `riddle/model.py` and runs `prove.py`, and it fixes the riddle if it has zero or several answers.

**Can I use my own voice?**
Yes. Record the script lines (leave a pause after "Pause now…"), then run `import_voice.py --audio take.m4a` instead of `narrate.py`.

**Can I use Mario, Spider-Man, Harry Potter or film versions of characters?**
No. Only public-domain book characters, drawn as their original books show them. This protects your channel from takedowns. See `riddle-studio/reference/casts.md`.

**Is the output really mine to post?**
Everything in the video is drawn and synthesized fresh: there is no stock footage, no downloaded music and no AI imagery. The code is MIT, the fonts are OFL and the Kokoro voice model is Apache-2.0. You are still responsible for checking the rules of the platforms you post to.

**Can it make videos in Hindi or other languages?**
The skill is built for English: the Kokoro voice, the `base.en` timing model and the script checks are English. Another language would mean changing the voice, the timing model and the checks.

**Where do the tools go, and how do I uninstall?**
Everything goes in `~/.cache/riddle-studio`, plus the skill link `~/.claude/skills/riddle-studio`. Delete both to uninstall.

**Can I run it in Claude Code on the web (cloud)?**
Yes. Allow the Hugging Face download hosts in the environment's network settings (see [Troubleshooting](#troubleshooting)) and use a setup script that runs `bash RiddleStudio/install.sh`, so each new session starts ready.

---

## Hindi quick guide

**Riddle Studio kya hai?** Yeh ek free Claude Code skill hai. Aap bolo **"make a riddle video"**, aur Claude ek bilkul nayi riddle banata hai, code se *prove* karta hai ki uska sirf ek hi answer hai, aur phir 45–60 second ka animated vertical Short bana deta hai (YouTube Shorts, Reels, TikTok aur X ke liye).

**Install kaise karein (ek baar):**

```bash
git clone https://github.com/VCbro/RiddleStudio.git
```

```bash
cd RiddleStudio && ./install.sh
```

Windows par: `riddle-studio` folder ko `C:\Users\<aap>\.claude\skills\` mein copy karo, phir `python riddle-studio\scripts\setup.py` chalao.

**Video kaise banayein:**

1. Ek khaali folder banao aur usme Claude Code kholo.
2. Bolo: **"make a riddle video"**. Cast (Wonderland ready hai) aur difficulty (easy / medium / hard) bata sakte ho, ya "you pick" bolo.
3. Claude riddle, answer aur trap dikhayega: **"go"** bolo ya apne notes do.
4. Claude 3 key frames dikhayega: **"go"** bolo.
5. Ready files: `out/<naam>_9x16.mp4` (Shorts/Reels), `out/<naam>_x_7x8.mp4` (X ke liye), covers, `riddle/proof.md` aur `qa/report.md`.

**Tips:**
- Post karte waqt caption mein sirf sawaal likho ("timer 0 hone se pehle solve kar sakte ho?"). **Answer caption mein mat likho**, taaki comments mein guesses aayein.
- Sirf public-domain characters use hote hain (Alice in Wonderland, Oz, Sherlock Holmes, Greek gods…). Mario, Marvel, Harry Potter jaise characters nahi.
- GPU ki zarurat nahi hai. Normal 6-core computer par render ~10 minute leta hai.
- Video abhi sirf English voice-over mein banta hai.

---

## License and credits

- Code: **MIT** (see `LICENSE`).
- Fonts: **SIL Open Font License 1.1** (`riddle-studio/fonts/OFL*.txt`): Amatic SC, IM Fell English SC, Nunito and Baloo 2.
- *Alice's Adventures in Wonderland* (1865) and John Tenniel's illustrations are public domain.
- Kokoro-82M (Apache-2.0) and faster-whisper (MIT) are downloaded by `setup.py`, not shipped here.
- The format follows the well-known animated riddle lessons in structure only: every riddle, character drawing, sound and line here is new.
