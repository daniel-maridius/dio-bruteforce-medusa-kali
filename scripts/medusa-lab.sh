#!/usr/bin/env bash
MODE="${1:-}"
TARGET="${2:-}"
mkdir -p logs
case "$MODE" in
  scan) timeout 25 nmap -Pn -sV -p 21,80,139,445 "$TARGET" | tee logs/nmap.txt ;;
  ftp) timeout 45 medusa -h "$TARGET" -U wordlists/users.txt -P wordlists/passwords.txt -M ftp -t 2 | tee logs/ftp.txt ;;
  smb) timeout 45 medusa -h "$TARGET" -U wordlists/users.txt -p msfadmin -M smbnt -t 1 | tee logs/smb.txt ;;
  *) echo "Uso: $0 {scan|ftp|smb} <IP_ALVO>"; exit 1 ;;
esac
