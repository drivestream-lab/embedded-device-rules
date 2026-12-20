#!/usr/bin/env bash
# Fail if MDC constitution files enumerate prayog skills, paste licensed
# MISRA text, or name a product / tenant.
set -euo pipefail

violations=0
for f in *.mdc; do
  [ -f "$f" ] || continue
  if grep -qE '^## Skills|^### Skills' "$f"; then
    echo "FAIL: skill catalog section in $f (use AGENTS.md + prayog-skills)"
    violations=1
  fi
  if grep -qE '`/[a-z][a-z0-9]*(-[a-z0-9]+)+`' "$f"; then
    echo "FAIL: slash-command skill reference in $f (constitution must not list prayog skills)"
    violations=1
  fi
  if grep -qiE 'MISRA C:2012 Rule [0-9]|© MISRA|MISRA Consortium' "$f"; then
    echo "FAIL: possible licensed MISRA wording in $f (use our own wording)"
    violations=1
  fi
  if grep -qiE '\b(vigil|setu|tarento|fleetwise|autrio|hmcl)\b' "$f"; then
    echo "FAIL: product or tenant name in $f (constitution stays product-neutral)"
    violations=1
  fi
done

if [ "$violations" -ne 0 ]; then
  exit 1
fi
echo "OK: MDC constitution boundary check passed"
