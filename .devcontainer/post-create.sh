#!/usr/bin/env bash
set -euo pipefail

# .env is gitignored, so create it from the template on first run
[ -f .env ] || cp .env.example .env

# psql client for ad-hoc queries
sudo apt-get update -qq && sudo apt-get install -y -qq postgresql-client
