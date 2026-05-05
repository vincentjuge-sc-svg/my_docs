#!/usr/bin/env bash
# build_docx.sh — Convert a Markdown position paper to a themed Word document.
#
# Steps:
#   1. pandoc  — converts MD → docx using reference template + Lua table-style filter
#   2. python  — post-processes the docx to apply the AL colour theme on all tables
#
# Usage:
#   ./scripts/build_docx.sh INPUT.md [OUTPUT.docx]
#   (OUTPUT defaults to INPUT with .docx extension, same directory)
#
# Environment overrides (all optional):
#   REFERENCE_DOC   pandoc reference template  (default: template.docx)
#   LUA_FILTER      Lua filter path            (default: scripts/table_style.lua)
#   TABLE_STYLE     Word table style name      (default: GridTable4-Accent1)
#   HEADER_COLOR    Header hex color           (default: 004A96)
#   HEADER_TEXT     Header text hex color      (default: FFFFFF)
#   BAND_COLOR      Band row hex color         (default: DCE6F1)
#   BORDER_COLOR    Border hex color           (default: 95B3D7)
#   SKIP_POST       Set to "1" to skip python post-processing
#
# Dependencies:
#   pandoc >= 2.17    https://pandoc.org
#   python-docx       installed via: uv add python-docx

set -euo pipefail

# ── Resolve paths ──────────────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 INPUT.md [OUTPUT.docx]" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="${2:-${INPUT%.*}.docx}"

REFERENCE_DOC="${REFERENCE_DOC:-$REPO_ROOT/template.docx}"
LUA_FILTER="${LUA_FILTER:-$SCRIPT_DIR/table_style.lua}"
POST_PROCESS_SCRIPT="$SCRIPT_DIR/post_process_docx.py"

# ── Validation ─────────────────────────────────────────────────────────────────
if ! command -v pandoc &>/dev/null; then
  echo "ERROR: pandoc not found. Install from https://pandoc.org" >&2
  exit 1
fi

if [[ ! -f "$INPUT" ]]; then
  echo "ERROR: input file not found: $INPUT" >&2
  exit 1
fi

if [[ ! -f "$REFERENCE_DOC" ]]; then
  echo "ERROR: reference doc not found: $REFERENCE_DOC" >&2
  exit 1
fi

if [[ ! -f "$LUA_FILTER" ]]; then
  echo "ERROR: Lua filter not found: $LUA_FILTER" >&2
  exit 1
fi

# ── Step 1 — pandoc ────────────────────────────────────────────────────────────
echo "[1/2] pandoc: $(basename "$INPUT") → $(basename "$OUTPUT")"

# Use a temp file so post-processing reads a complete file even if the same path is used
PANDOC_OUT="$(mktemp /tmp/build_docx_XXXXXX.docx)"

pandoc \
  --from markdown \
  --to docx \
  --reference-doc="$REFERENCE_DOC" \
  --lua-filter="$LUA_FILTER" \
  --resource-path="$(dirname "$INPUT")" \
  --standalone \
  --output="$PANDOC_OUT" \
  "$INPUT"

echo "    pandoc done → $PANDOC_OUT"

# ── Step 2 — python post-processing ───────────────────────────────────────────
if [[ "${SKIP_POST:-0}" == "1" ]]; then
  echo "[2/2] post-processing skipped (SKIP_POST=1)"
  mv "$PANDOC_OUT" "$OUTPUT"
else
  echo "[2/2] post_process_docx.py: applying AL table theme"

  # Export colour config so the python script picks them up
  export TABLE_STYLE="${TABLE_STYLE:-GridTable4-Accent1}"
  export HEADER_COLOR="${HEADER_COLOR:-004A96}"
  export HEADER_TEXT="${HEADER_TEXT:-FFFFFF}"
  export BAND_COLOR="${BAND_COLOR:-DCE6F1}"
  export BORDER_COLOR="${BORDER_COLOR:-95B3D7}"

  if command -v uv &>/dev/null && [[ -f "$REPO_ROOT/pyproject.toml" ]]; then
    uv run python "$POST_PROCESS_SCRIPT" "$PANDOC_OUT" "$OUTPUT"
  else
    python3 "$POST_PROCESS_SCRIPT" "$PANDOC_OUT" "$OUTPUT"
  fi

  rm -f "$PANDOC_OUT"
fi

echo ""
echo "Done → $OUTPUT"
