#!/usr/bin/env bash
# Usage: ./build.sh book-001-careful-work
# Needs: pandoc and typst on PATH.
set -euo pipefail
BOOK="${1:?Usage: ./build.sh <book-folder-name>}"
DIR="books/$BOOK"
[ -f "$DIR/manuscript.md" ] || { echo "No manuscript at $DIR/manuscript.md"; exit 1; }
mkdir -p "$DIR/output"

# 1. Markdown -> Typst body (smart typography stays with Typst, so quotes follow the book's language)
{
  echo '#import "/templates/interior.typ": *'
  pandoc "$DIR/manuscript.md" -f markdown -t typst --wrap=none
} > "$DIR/body.typ"

# 2. Typst -> PDF. --ignore-system-fonts = same result on every computer.
typst compile --root . --ignore-system-fonts \
  --input "book=books/$BOOK" templates/main.typ "$DIR/output/interior.pdf"

echo "Built $DIR/output/interior.pdf"
