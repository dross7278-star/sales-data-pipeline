#!/usr/bin/env bash
# Starts the database and the Northstar dashboard when the Codespace starts.
set -euo pipefail

cd "$(dirname "$0")/.."

docker compose up -d

for _ in $(seq 1 30); do
    if docker compose exec -T db pg_isready -U sales -q 2>/dev/null; then
        break
    fi
    sleep 1
done

if [ ! -x .venv/bin/python ]; then
    python3 -m venv .venv
    .venv/bin/pip install -e .
fi

# Skip if the dashboard is already running.
if curl -sf -o /dev/null http://127.0.0.1:5000/; then
    echo "Dashboard already running on port 5000."
    exit 0
fi

DATABASE_URL=postgresql://sales:sales@localhost:5432/sales \
    nohup .venv/bin/python -m sales_pipeline.web \
    >/tmp/northstar-web.log 2>&1 &

echo "Dashboard starting on port 5000 (logs: /tmp/northstar-web.log)."
