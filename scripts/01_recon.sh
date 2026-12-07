#!/bin/bash
# Reconhecimento inicial do alvo antes de qualquer ataque de força bruta.
# Uso: ./01_recon.sh <ip_do_alvo>

ALVO="${1:-192.168.56.102}"

echo "[*] Descobrindo hosts ativos na rede host-only..."
nmap -sn 192.168.56.0/24

echo "[*] Varredura completa de portas em $ALVO..."
nmap -sV -p- "$ALVO"

echo "[*] Enumerando usuários via SMB (RID cycling)..."
enum4linux -U "$ALVO"
