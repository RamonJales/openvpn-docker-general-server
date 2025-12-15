#!/bin/bash
if [ -z "$1" ]; then echo "Uso: $0 <usuario>"; exit 1; fi
docker compose run --rm openvpn easyrsa build-client-full $1 nopass
docker compose run --rm openvpn ovpn_getclient $1 > "$1.ovpn"
echo "Gerado: $1.ovpn"
