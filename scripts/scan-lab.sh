#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-}"
if [[ -z "$TARGET" ]]; then
  echo "Uso: $0 <IP_DO_ALVO_ISOLADO>"
  exit 1
fi

nmap -sV -p 21,22,80,139,445 "$TARGET"
