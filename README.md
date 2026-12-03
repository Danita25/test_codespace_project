# PG Observability

PostgreSQL monitoring stack: Prometheus, Grafana, and Alertmanage set up, with simulated failure scenarios and incident runbooks.

## Roadmap
[x] PostgreSQL via Docker Compose (pg_stat_statements, slow query logging)
[x] postgres_exporter + Prometheus
[ ] Grafana dashboards
[ ] Alert rules (Alertmanager)
[ ] Workload generator
[ ] Failure scenarios + runbooks (incidents/)

## Quick start
```bash
cp .env.example .env   # set a real password
docker compose up -d
docker compose ps      # postgres should report "healthy"
docker exec -it pg-primary psql -U app -d appdb -c "SELECT version();"
./scripts/smoke-test.sh
```
Prometheus UI: http://localhost:9090 (Status → Targets)

Init scripts only run on an empty data volume. After changing anything in db/init/, reset with docker compose down -v.

## Run in GitHub Codespaces
1. Repository page: Code → Codespaces → Create codespace on main.
2. Wait for the container build. .env is created from .env.example automatically.
3. In the terminal: docker compose up -d
4. Connect: psql -h localhost -U app -d appdb
