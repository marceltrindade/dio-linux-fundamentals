#!/bin/bash
# iac2.sh — provisiona um servidor web Apache do zero (DIO / Linux Fundamentals)
# Uso: sudo bash iac2.sh   (em uma VM Debian/Ubuntu)

# Aborta na primeira falha: se o update falhar, não faz o resto pela metade.
set -euo pipefail

# Evita que o apt pare esperando resposta em prompt de configuração.
export DEBIAN_FRONTEND=noninteractive

echo "Atualizando o servidor..."
apt-get update
apt-get upgrade -y

echo "Instalando Apache, unzip e wget..."
apt-get install -y apache2 unzip wget

echo "Baixando a aplicação..."
cd /tmp
wget -q -O main.zip https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
rm -rf linux-site-dio-main
unzip -q -o main.zip

echo "Copiando os arquivos para o diretório padrão do Apache..."
cp -R linux-site-dio-main/. /var/www/html/

echo "Servidor web provisionado. Acesse http://<IP-da-VM> no navegador."
