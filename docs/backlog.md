# Backlog

Planned improvements, grouped by area. Tick items as they are completed.

## Pending now
- [ ] Set `POSTGRES_USER=postgres` in `.env.example` (admin role, separate from the application role)
- [ ] Replace `-U app` with `-U postgres` in the `psql` examples in `README.md`

## Accounts and credentials
- [ ] `app` role: non-superuser, owns its own schema, used by the workload generator and API (`APP_PASSWORD`, `db/init/03-app-role.sh`)
- [ ] `grafana_ro` role: read-only, used only by the Grafana datasource
- [ ] Revoke default `PUBLIC` privileges on the application database
- [ ] Enforce `scram-sha-256` authentication and restrict `pg_hba.conf` to the compose network
- [ ] Grafana admin password from `.env` (no default `admin`/`admin`)
- [ ] Alertmanager notification credentials from `.env`
- [ ] Credential rotation procedure documented in `incidents/` or `docs/`
- [ ] Codespaces: use Codespaces secrets instead of generating `.env` with template values

## Monitoring stack
- [ ] Grafana with provisioned datasource and dashboards as code
- [ ] Dashboards: connections, TPS, cache hit ratio, locks, replication, top queries (`pg_stat_statements`)
- [ ] Alertmanager and alert rules: connection saturation, replication lag, long transactions, dead tuples
- [ ] Alert routing and inhibition rules to reduce noise
- [ ] Custom `postgres_exporter` queries
- [ ] `node_exporter` and `cAdvisor` for host and container metrics

## Workload and failure scenarios
- [ ] Workload generator simulating OLTP traffic
- [ ] Failure scenarios: slow query, connection leak, replication lag spike, lock contention
- [ ] Incident runbook for each scenario in `incidents/`
- [ ] Streaming replica for the replication scenarios

## Repository quality
- [ ] GitHub Actions: start the stack and run `scripts/smoke-test.sh`
- [ ] Pin the devcontainer base image tag
- [ ] "Open in GitHub Codespaces" badge in `README.md`
- [ ] Architecture diagram in `README.md`
- [ ] Blog post on the project, written in anonymised, pattern-based form
