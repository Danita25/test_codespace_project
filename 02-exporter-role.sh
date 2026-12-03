#!/usr/bin/env bash
# Least-privilege monitoring role for postgres_exporter.
# Runs once, on first initialisation of an empty data volume.
set -euo pipefail

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<SQL
CREATE ROLE exporter LOGIN PASSWORD '${EXPORTER_PASSWORD}' CONNECTION LIMIT 3;
GRANT pg_monitor TO exporter;
SQL
