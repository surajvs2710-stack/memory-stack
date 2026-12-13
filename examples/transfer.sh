#!/usr/bin/env bash
# GOD-MEMORY transfer script — pack or unpack the entire stack.
# Usage: ./transfer.sh pack [outfile]   -> creates a portable .tar.gz
#        ./transfer.sh unpack <file>     -> restores into this folder
set -euo pipefail
STACK="$(cd "$(dirname "$0")" && pwd)"
cd "$STACK"

case "${1:-}" in
  pack)
    OUT="${2:-$HOME/memory-stack-$(date +%F).tar.gz}"
    tar --exclude='./venvs' --exclude='./backups' -czf "$OUT" \
      bin graymatter memoria whycode-data CONCEPT.md mcp.json transfer.sh
    echo "packed -> $OUT"
    sha256sum "$OUT" | tee "$OUT.sha256"
    ;;
  unpack)
    [ -n "${2:-}" ] || { echo "usage: transfer.sh unpack <file>"; exit 1; }
    tar -xzf "$2" -C "$STACK"
    echo "unpacked into $STACK"
    ;;
  *)
    echo "usage: transfer.sh pack [outfile] | unpack <file>"; exit 1 ;;
esac
