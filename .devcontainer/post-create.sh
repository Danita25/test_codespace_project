#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [ ! -f .env ]; then
  [ -f .env.example ] || { echo "ERROR: .env.example not found in $(pwd)" >&2; exit 1; }
  cp .env.example .env
fi

sudo apt-get update -qq && sudo apt-get install -y -qq postgresql-client