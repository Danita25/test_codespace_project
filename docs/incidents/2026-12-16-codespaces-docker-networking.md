# Incident: Docker Networking Failure in GitHub Codespaces

**Date:** 16 December 2026  
**Severity:** Low – development environment issue  
**Status:** Partially resolved

### 1. Summary
Docker containers in GitHub Codespaces could not reliably communicate over the Docker Compose network. As a result, `postgres_exporter` could not connect to PostgreSQL and Prometheus could not collect database metrics.

### 2. Impact
- PostgreSQL was running and healthy.
- PostgreSQL metrics were unavailable to Prometheus during the incident.
- Development and monitoring validation were temporarily blocked.
- No database data loss occurred.

### 3. Root Cause
The legacy iptables `FORWARD` chain had a default `DROP` policy and lacked an appropriate forwarding rule for the Docker Compose bridge network.

### 4. Resolution
Applied a narrowly scoped iptables rule to allow traffic within the Compose bridge:

```bash
sudo iptables-legacy -I FORWARD 1 \
  -i br-3bf178433498 \
  -o br-3bf178433498 \
  -j ACCEPT
```

This restored container-to-container connectivity.

### 5. Verification
The automated smoke test passed:

```text
PASS  postgres container healthy
PASS  prometheus ready
PASS  pg_up == 1
PASS  all scrape targets up
```

Prometheus confirmed both scrape targets were healthy.

### 6. Follow-up Actions
- [ ] Investigate remaining Docker DNS and outbound DNS failures.
- [ ] Implement a persistent firewall fix.
- [ ] Verify connectivity after a Codespace restart.
- [ ] Re-run the smoke test.

### 7. Lessons Learned
A healthy container does not guarantee network connectivity. Testing by IP address, inspecting firewall rules and validating with automated smoke tests helped isolate and resolve the issue.