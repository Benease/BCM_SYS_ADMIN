#!/usr/bin/env bash
set -euo pipefail

echo "WARNING: This will delete all containers and local data volumes."
read -p "Continue? [y/N] " confirm

if [[ "${confirm,,}" != "y" ]]; then
  echo "Aborted."
  exit 0
fi

docker compose down -v --remove-orphans
echo "Sandbox reset complete. Run: docker compose up -d"