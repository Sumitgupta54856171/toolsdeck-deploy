#!/usr/bin/env bash
set -euo pipefail

DEPLOY_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
COMPOSE_FILE="$DEPLOY_DIR/docker-compose.yml"

compose() (
  cd "$DEPLOY_DIR"
  docker compose --project-directory "$DEPLOY_DIR" --file "$COMPOSE_FILE" "$@"
)

while true; do
  printf '\nToolsDeck Docker Compose\n'
  printf '1) Run Compose\n'
  printf '2) Update Docker image\n'
  printf '3) Restart Compose\n'
  printf '0) Exit\n\n'

  if ! read -r -p 'Select an option: ' choice; then
    exit 0
  fi

  case "$choice" in
    1)
      compose up --detach --pull missing --wait --wait-timeout 120
      printf 'ToolsDeck is ready at http://%s/\n' "$(compose port toolsdeck 3047)"
      ;;
    2)
      compose pull --policy always toolsdeck
      compose up --detach --pull never --wait --wait-timeout 120
      printf 'ToolsDeck is updated and ready at http://%s/\n' "$(compose port toolsdeck 3047)"
      ;;
    3)
      compose restart toolsdeck
      ;;
    0)
      exit 0
      ;;
    *)
      printf 'Select 1, 2, 3 or 0.\n' >&2
      ;;
  esac
done
