#!/usr/bin/env bash
LOG="${1:-logs/sample-auth.log}"
LIMIT="${2:-3}"
awk -F'"' '/FAIL LOGIN/ {c[$2]++} END {for (ip in c) if (c[ip] >= '"$LIMIT"') print "ALERTA IP " ip " -> " c[ip] " falhas"}' "$LOG"
