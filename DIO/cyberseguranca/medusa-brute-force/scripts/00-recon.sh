#!/usr/bin/env bash
# =====================================================================
# 00-recon.sh  -  Reconhecimento do alvo com Nmap
# Uso: ./00-recon.sh <IP_ALVO>   (ex.: ./00-recon.sh 192.168.56.20)
# Ambiente de laboratorio isolado (host-only). Uso educacional apenas.
# =====================================================================
set -euo pipefail
ALVO="${1:?Informe o IP do alvo. Ex.: ./00-recon.sh 192.168.56.20}"

echo "[*] Descobrindo hosts ativos na mesma rede do alvo..."
REDE="$(echo "$ALVO" | cut -d. -f1-3).0/24"
nmap -sn "$REDE"

echo "[*] Varredura de servicos e versoes no alvo ${ALVO}..."
nmap -sV -p 21,80,139,445 "$ALVO"
