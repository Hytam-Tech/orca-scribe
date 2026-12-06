#!/usr/bin/env sh
# Mirror shared skills from .agents/skills/ to .claude/skills/, or verify parity with --check.
# Excludes agent-specific skills (research-workflows-lite, academic-research-suite).

set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
AGENTS_DIR="$REPO_ROOT/.agents/skills"
CLAUDE_DIR="$REPO_ROOT/.claude/skills"

CHECK=0
if [ "${1:-}" = "--check" ]; then
  CHECK=1
fi

is_excluded() {
  case "$1" in
    research-workflows-lite|academic-research-suite) return 0 ;;
    *) return 1 ;;
  esac
}

if [ ! -d "$AGENTS_DIR" ]; then
  echo "Missing directory: $AGENTS_DIR" >&2
  exit 1
fi

if [ "$CHECK" -eq 1 ]; then
  if [ ! -d "$CLAUDE_DIR" ]; then
    echo "Missing directory: $CLAUDE_DIR" >&2
    exit 1
  fi

  ERRORS=0
  COUNT=0
  for dir in "$AGENTS_DIR"/*; do
    [ -d "$dir" ] || continue
    skill="$(basename "$dir")"
    if is_excluded "$skill"; then
      continue
    fi
    COUNT=$((COUNT + 1))
    if [ ! -d "$CLAUDE_DIR/$skill" ]; then
      echo "ERROR: Missing in .claude/skills/: $skill" >&2
      ERRORS=1
      continue
    fi
    if ! diff -rq "$dir" "$CLAUDE_DIR/$skill" >/dev/null 2>&1; then
      echo "ERROR: Drift detected in $skill" >&2
      ERRORS=1
    fi
  done

  for dir in "$CLAUDE_DIR"/*; do
    [ -d "$dir" ] || continue
    skill="$(basename "$dir")"
    if is_excluded "$skill" || [ ! -d "$AGENTS_DIR/$skill" ]; then
      echo "ERROR: Unexpected skill in .claude/skills/: $skill" >&2
      ERRORS=1
    fi
  done

  if [ "$ERRORS" -ne 0 ]; then
    exit 1
  fi

  echo "OK: $COUNT shared skills are byte-for-byte synced."
  exit 0
fi

mkdir -p "$CLAUDE_DIR"
COUNT=0
for dir in "$AGENTS_DIR"/*; do
  [ -d "$dir" ] || continue
  skill="$(basename "$dir")"
  if is_excluded "$skill"; then
    continue
  fi
  COUNT=$((COUNT + 1))
  rm -rf "$CLAUDE_DIR/$skill"
  cp -R "$dir" "$CLAUDE_DIR/$skill"
done

echo "Synced $COUNT shared skills from .agents/skills/ to .claude/skills/."
