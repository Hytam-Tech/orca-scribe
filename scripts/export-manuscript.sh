#!/usr/bin/env sh
# Export a Markdown manuscript to DOCX, PDF, or LaTeX using Pandoc.
# Never modifies the original source file.

set -eu

usage() {
  cat <<'EOF'
Usage: scripts/export-manuscript.sh <input.md> [--format docx|pdf|tex] [--output <path>] [--bib <refs.bib>] [--csl <style.csl>] [--reference-doc <template.docx>]
EOF
}

if [ "$#" -lt 1 ]; then
  usage >&2
  exit 1
fi

INPUT_FILE="$1"
shift

FORMAT="docx"
OUTPUT_FILE=""
BIB_FILE=""
CSL_FILE=""
REF_DOC=""

while [ "$#" -gt 0 ]; do
  case "$1" in
    --format|-f)
      FORMAT="$2"
      shift 2
      ;;
    --output|-o)
      OUTPUT_FILE="$2"
      shift 2
      ;;
    --bib|-b)
      BIB_FILE="$2"
      shift 2
      ;;
    --csl)
      CSL_FILE="$2"
      shift 2
      ;;
    --reference-doc)
      REF_DOC="$2"
      shift 2
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

case "$FORMAT" in
  docx|pdf|tex) ;;
  *)
    echo "Unsupported format: $FORMAT (expected docx, pdf, or tex)" >&2
    exit 1
    ;;
esac

if [ ! -f "$INPUT_FILE" ]; then
  echo "Input file not found: $INPUT_FILE" >&2
  exit 1
fi

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Pandoc is not installed or not on PATH. Install it from https://pandoc.org/installing.html and try again." >&2
  exit 1
fi

if [ -z "$OUTPUT_FILE" ]; then
  STEM="${INPUT_FILE%.*}"
  OUTPUT_FILE="${STEM}.${FORMAT}"
fi

OUT_DIR="$(dirname "$OUTPUT_FILE")"
mkdir -p "$OUT_DIR"

set -- "$INPUT_FILE" -o "$OUTPUT_FILE"

if [ -n "$BIB_FILE" ]; then
  if [ ! -f "$BIB_FILE" ]; then
    echo "Bibliography file not found: $BIB_FILE" >&2
    exit 1
  fi
  set -- "$@" --citeproc --bibliography "$BIB_FILE"
fi

if [ -n "$CSL_FILE" ]; then
  if [ ! -f "$CSL_FILE" ]; then
    echo "CSL file not found: $CSL_FILE" >&2
    exit 1
  fi
  set -- "$@" --csl "$CSL_FILE"
fi

if [ -n "$REF_DOC" ]; then
  if [ ! -f "$REF_DOC" ]; then
    echo "Reference DOCX not found: $REF_DOC" >&2
    exit 1
  fi
  set -- "$@" --reference-doc "$REF_DOC"
fi

pandoc "$@"

if [ ! -s "$OUTPUT_FILE" ]; then
  echo "Export did not produce a non-empty output file: $OUTPUT_FILE" >&2
  exit 1
fi

echo "Exported: $OUTPUT_FILE"
if [ "$FORMAT" = "docx" ]; then
  echo "Tip: Open this .docx file in Orca with the Word Document Viewer plugin to preview layout, tables, and references."
fi
