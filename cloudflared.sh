#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/cloudflared"
CONFIG_FILE="$CONFIG_DIR/config.yml"

mkdir -p "$CONFIG_DIR"

cat > "$CONFIG_FILE" <<'YAML'
tunnel: f506771c-4499-46f8-a548-84f2e8a9c3d4

ingress:
  - hostname: toolsdeck.com.cv
    service: http://127.0.0.1:3000
  - service: http_status:404
YAML

printf 'Cloudflare configuration saved to %s\n\n' "$CONFIG_FILE"
printf 'Run this command manually with your tunnel token:\n'
printf 'cloudflared tunnel --config %q run --token <YOUR_TOKEN>\n' "$CONFIG_FILE"
