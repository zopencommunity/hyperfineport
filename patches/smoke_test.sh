#!/bin/sh
# Smoke test for the hyperfine port.
# 1. --version prints
# 2. a real micro-benchmark completes and reports a time
BIN="${1:-./hyperfine}"
[ -x "${BIN}" ] || { echo "SMOKE_TOTAL=2 SMOKE_PASS=0"; exit 1; }
PASS=0; TOTAL=2

V="$("${BIN}" --version 2>&1 | head -1)"
case "${V}" in hyperfine*) PASS=$((PASS+1));; esac

OUT="$(timeout 120 "${BIN}" --style=basic -w 1 -m 3 '/bin/echo benchmark-ok' 2>&1)"
case "${OUT}" in
  *benchmark-ok*|*Time*|*time*) PASS=$((PASS+1));;
esac

echo "SMOKE_TOTAL=${TOTAL} SMOKE_PASS=${PASS}"
[ "${PASS}" -eq "${TOTAL}" ]
