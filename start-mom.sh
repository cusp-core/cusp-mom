#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE="${1:-$SCRIPT_DIR/../mom-workspace}"

# Load .env
if [ -f "$SCRIPT_DIR/.env" ]; then
  set -a
  source "$SCRIPT_DIR/.env"
  set +a
else
  echo "Error: .env file not found at $SCRIPT_DIR/.env"
  exit 1
fi

mkdir -p "$WORKSPACE"
exec node "$SCRIPT_DIR/packages/mom/dist/main.js" "$WORKSPACE"
