#!/usr/bin/env bash
# Transplant the AI Vibe Coding 7-doc suite & .agents/ rules into an existing project directory.
# Usage: bash apply.sh <target_dir> [--force] [--add-gitignore]

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: bash apply.sh <target_dir> [--force] [--add-gitignore]" >&2
  exit 1
fi

TARGET="$1"
shift
FORCE=0
ADD_GITIGNORE=0

for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    --add-gitignore) ADD_GITIGNORE=1 ;;
    *) echo "Unknown flag: $arg" >&2; exit 1 ;;
  esac
done

SOURCE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$TARGET"
TARGET_FULL="$(cd "$TARGET" && pwd)"

FILES=(
  "AGENTS.md"
  "README.md"
  "ARCHITECTURE.md"
  "TASKS.md"
  "PROGRESS.md"
  "DECISIONS.md"
  "HANDOFF.md"
  ".agents/rules/vibe-coding.md"
  ".agents/rules/karpathy-guidelines.md"
  ".agents/skills/karpathy-guidelines/SKILL.md"
)

for rel in "${FILES[@]}"; do
  src="$SOURCE_ROOT/$rel"
  dst="$TARGET_FULL/$rel"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ "$FORCE" -eq 0 ]; then
    echo "[skip] $rel already exists (use --force to overwrite)"
  else
    cp "$src" "$dst"
    echo "[copy] $rel"
  fi
done

if [ "$ADD_GITIGNORE" -eq 1 ]; then
  GI="$TARGET_FULL/.gitignore"
  MARKER="# === AI Vibe Coding Prompt Suite & Agent Rules (Local Only) ==="
  if [ ! -f "$GI" ] || ! grep -Fq "$MARKER" "$GI"; then
    cat >> "$GI" <<'EOF'

# === AI Vibe Coding Prompt Suite & Agent Rules (Local Only) ===
/AGENTS.md
/README.md
/ARCHITECTURE.md
/TASKS.md
/PROGRESS.md
/DECISIONS.md
/HANDOFF.md
/.agents/
EOF
    echo "[update] Appended Vibe Coding ignore rules to .gitignore"
  else
    echo "[skip] .gitignore already contains Vibe Coding ignore rules"
  fi
fi

echo ""
echo "Done! Next: fill in Part B of $TARGET_FULL/AGENTS.md for your project."
