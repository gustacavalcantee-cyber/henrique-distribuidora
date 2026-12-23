#!/bin/bash

# Instalador do Henrique Vendas
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_SOURCE="${SCRIPT_DIR}/Henrique Vendas.app"
APP_DEST="/Applications/Henrique Vendas.app"

echo "========================================"
echo "  Instalando Henrique Vendas..."
echo "========================================"

# Fecha o programa se estiver aberto: so um pode rodar por vez, e a versao
# antiga aberta impediria a nova de abrir
APP_PROC="Henrique Vendas.app/Contents/MacOS/"
if pgrep -f "$APP_PROC" > /dev/null; then
  echo "Fechando o programa aberto..."
  pkill -TERM -f "$APP_PROC"
  for _ in $(seq 1 20); do
    pgrep -f "$APP_PROC" > /dev/null || break
    sleep 0.5
  done
  if pgrep -f "$APP_PROC" > /dev/null; then
    echo "Nao foi possivel fechar o programa. Feche o Henrique Vendas e rode o instalador de novo."
    exit 1
  fi
fi

# Remove versao antiga se existir
if [ -d "$APP_DEST" ]; then
  echo "Removendo versao anterior..."
  rm -rf "$APP_DEST"
fi

# Copia o app para Applications
echo "Copiando para Applications..."
cp -r "$APP_SOURCE" "$APP_DEST"

# Remove bloqueio de seguranca do macOS
echo "Configurando permissoes..."
xattr -cr "$APP_DEST"

echo ""
echo "Instalado com sucesso!"
echo "Abrindo o programa..."
sleep 1
open "$APP_DEST"
