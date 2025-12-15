#!/bin/bash
if [ -z "$1" ]; then echo "Uso: $0 <usuario>"; exit 1; fi
docker compose run --rm openvpn ovpn_revokeclient $1 remove
echo "Revogado: $1"
