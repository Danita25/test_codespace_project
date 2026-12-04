# Architecture

```mermaid
flowchart LR
    wl["Workload generator"] -->|"SQL traffic"| pg[("PostgreSQL")]
    exp["postgres_exporter"] -->|"reads statistics"| pg
    prom["Prometheus"] -->|"scrapes metrics"| exp
    prom -->|"sends firing alerts"| am["Alertmanager"]
    graf["Grafana"] -->|"queries metrics"| prom
```

## Interactions

- **Workload generator:** sends simulated OLTP traffic to PostgreSQL and triggers failure scenarios such as slow queries and connection leaks.
- **PostgreSQL:** records its activity in statistics views and `pg_stat_statements`.
- **postgres_exporter:** reads those statistics with a read-only monitoring role and exposes them as metrics.
- **Prometheus:** scrapes the exporter at a fixed interval, stores the time series and evaluates alert rules.
- **Alertmanager:** receives alerts from Prometheus and handles grouping, routing and notification.
- **Grafana:** queries Prometheus to display dashboards.
