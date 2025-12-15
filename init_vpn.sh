#!/bin/bash

# Carrega as variáveis do .env
if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo "ERRO: Arquivo .env não encontrado!"
    exit 1
fi

echo "=== Configurando OpenVPN para: $VPN_HOST na porta $VPN_PORT ==="
echo "=== Rota para rede interna: $TARGET_SUBNET / $TARGET_MASK ==="

# Gera a configuração usando as variáveis do .env
docker compose run --rm openvpn ovpn_genconfig -u udp://$VPN_HOST:$VPN_PORT -p "route $TARGET_SUBNET $TARGET_MASK"

echo "=== Inicializando PKI (Defina uma senha segura para a CA) ==="
docker compose run --rm openvpn ovpn_initpki

echo "=== Tudo pronto! ==="
