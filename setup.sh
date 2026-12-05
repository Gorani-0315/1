#!/usr/bin/env bash
#
# Claude Code Starter - installs the Karpathy-style CLAUDE.md into ~/.claude/
#
# Safe and idempotent:
#   - creates ~/.claude/ if it does not exist
#   - backs up an existing ~/.claude/CLAUDE.md to CLAUDE.md.bak.<timestamp>
#   - skips the copy when the file is already identical
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/CLAUDE.md"
DEST_DIR="$HOME/.claude"
DEST="$DEST_DIR/CLAUDE.md"
STAMP="$(date +%Y%m%d-%H%M%S)"

if [ ! -f "$SRC" ]; then
  echo "ERROR: CLAUDE.md not found at $SRC" >&2
  echo "       Run this script from inside the claude-code-starter folder." >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

if [ -f "$DEST" ] && cmp -s "$SRC" "$DEST"; then
  echo "OK       already up to date: $DEST (nothing changed)"
else
  if [ -f "$DEST" ]; then
    BACKUP="$DEST.bak.$STAMP"
    cp -p "$DEST" "$BACKUP"
    echo "BACKUP   $DEST -> $BACKUP"
  fi
  cp "$SRC" "$DEST"
  echo "INSTALL  $SRC -> $DEST"
fi

echo
if command -v claude >/dev/null 2>&1; then
  echo "claude   $(claude --version 2>/dev/null || echo '(version unknown)')"
else
  echo "WARN     'claude' is not on your PATH. Install Claude Code first:"
  echo "         curl -fsSL https://claude.ai/install.sh | bash"
fi

cat <<'NEXT'

--------------------------------------------------------------------------
Next: install the plugins (run these INSIDE claude, one line at a time)
--------------------------------------------------------------------------
  claude            # start Claude Code in this folder

  # 1) Karpathy guidelines (marketplace -> plugin)
  /plugin marketplace add multica-ai/andrej-karpathy-skills
  /plugin install andrej-karpathy-skills@karpathy-skills

  # 2) Superpowers (already listed in Anthropic's official marketplace)
  /plugin install superpowers@claude-plugins-official

  # 3) claude-mem (persistent memory between sessions)
  /plugin marketplace add thedotmack/claude-mem
  /plugin install claude-mem

Then type /plugin to check what is installed and restart Claude Code.
--------------------------------------------------------------------------
NEXT
