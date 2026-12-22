#!/bin/sh
set -eu

api_url=${VITE_API_URL:?Defina VITE_API_URL com a URL base da API}
if ! printf '%s' "$api_url" | grep -Eq '^https?://[A-Za-z0-9.-]+(:[0-9]+)?(/[A-Za-z0-9._~/-]*)?$'; then
    echo 'VITE_API_URL deve ser uma URL HTTP(S) válida.' >&2
    exit 1
fi

printf 'window.API_URL = "%s";\n' "$api_url" > /usr/share/nginx/html/runtime-config.js
