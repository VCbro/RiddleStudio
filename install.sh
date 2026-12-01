#!/usr/bin/env bash
# One-command install for Riddle Studio (Linux / macOS).
#   ./install.sh            install the tools and register the skill for Claude Code
#   ./install.sh --check    only report what is installed
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL="$REPO/riddle-studio"
PYTHON="${PYTHON:-python3}"

if ! command -v "$PYTHON" >/dev/null 2>&1; then
  echo "Python 3.10+ is needed: https://www.python.org/downloads/" >&2
  exit 1
fi

if [[ "${1:-}" == "--check" ]]; then
  exec "$PYTHON" "$SKILL/scripts/setup.py" --check
fi

# 1. Register the skill for Claude Code (user-wide). The repo also carries
#    .claude/skills/riddle-studio, so it works inside this folder without this step.
mkdir -p "$HOME/.claude/skills"
ln -sfn "$SKILL" "$HOME/.claude/skills/riddle-studio"
echo "skill linked: ~/.claude/skills/riddle-studio -> $SKILL"

# 2. Install the free tools into ~/.cache/riddle-studio (venv, Kokoro voice,
#    faster-whisper, fonts, browser). HF_HUB_DISABLE_XET makes the Hugging Face
#    download use plain HTTPS, which works behind strict proxies.
HF_HUB_DISABLE_XET="${HF_HUB_DISABLE_XET:-1}" "$PYTHON" "$SKILL/scripts/setup.py"
