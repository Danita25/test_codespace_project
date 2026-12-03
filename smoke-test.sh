#!/usr/bin/env bash
# Verifies the stack end to end. Exits non-zero on failure.
# Usage: ./scripts/smoke-test.sh
set -uo pipefail

PROM="http://localhost:9090"
FAILED=0

pass() { echo "PASS  $1"; }
fail() { echo "FAIL  $1"; FAILED=1; }

wait_for() { # description, command, timeout_seconds
  local desc="$1" cmd="$2" timeout="${3:-60}" i=0
  until eval "$cmd" >/dev/null 2>&1; do
    i=$((i + 2)); [ "$i" -ge "$timeout" ] && { fail "$desc"; return 1; }
    sleep 2
  done
  pass "$desc"
}

wait_for "postgres container healthy" \
  "[ \"\$(docker inspect -f '{{.State.Health.Status}}' pg-primary)\" = healthy ]" 60

wait_for "prometheus ready" "curl -sf $PROM/-/ready" 60

# pg_up == 1 means postgres_exporter can connect to the database
wait_for "pg_up == 1" \
  "curl -sf '$PROM/api/v1/query?query=pg_up' | grep -q '\"1\"\]'" 60

# every scrape target reports up == 1; none report 0
UP=$(curl -sf "$PROM/api/v1/query?query=up" || true)
if [ -n "$UP" ] && ! echo "$UP" | grep -q '"0"\]' && [ "$(echo "$UP" | grep -o '"1"\]' | wc -l)" -ge 2 ]; then
  pass "all scrape targets up"
else
  fail "all scrape targets up"
fi

exit "$FAILED"
