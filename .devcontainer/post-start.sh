
#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Waiting for Docker daemon..."

for i in {1..30}; do
    if docker info >/dev/null 2>&1; then
        break
    fi

    if [ "$i" -eq 30 ]; then
        echo "ERROR: Docker daemon did not become ready." >&2
        exit 1
    fi

    sleep 2
done

echo "Creating Docker Compose containers and network..."
docker compose create

postgres_id=$(docker compose ps --all -q postgres)

if [ -z "$postgres_id" ]; then
    echo "ERROR: PostgreSQL container not found." >&2
    exit 1
fi

network_name=$(docker inspect "$postgres_id" \
    --format '{{range $name, $_ := .NetworkSettings.Networks}}{{$name}}{{end}}')

if [ -z "$network_name" ]; then
    echo "ERROR: Could not identify Docker network." >&2
    exit 1
fi

network_id=$(docker network inspect "$network_name" \
    --format '{{.Id}}')

bridge="br-${network_id:0:12}"

if [ ! -d "/sys/class/net/$bridge" ]; then
    echo "ERROR: Docker bridge $bridge not found." >&2
    exit 1
fi

echo "Configuring firewall for $bridge..."

if ! sudo iptables-legacy -C FORWARD \
    -i "$bridge" \
    -o "$bridge" \
    -j ACCEPT 2>/dev/null; then

    sudo iptables-legacy -I FORWARD 1 \
        -i "$bridge" \
        -o "$bridge" \
        -j ACCEPT
fi

echo "Starting Docker Compose services..."
docker compose up -d

echo "Codespaces startup finished."