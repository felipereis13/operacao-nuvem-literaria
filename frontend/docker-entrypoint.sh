#!/bin/sh
set -eu

api_url=${VITE_API_URL:?Defina VITE_API_URL com a URL base da API}
case "$api_url" in
    *[!a-zA-Z0-9.:/_~-]*) api_url='' ;;
esac
case "$api_url" in
    http://?*|https://?*) ;;
    *) echo 'VITE_API_URL deve ser uma URL HTTP(S) válida.' >&2; exit 1 ;;
esac

printf 'window.API_URL = "%s";\n' "$api_url" > /usr/share/nginx/html/runtime-config.js
