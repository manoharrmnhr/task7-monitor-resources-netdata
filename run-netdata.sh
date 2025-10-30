#!/usr/bin/env bash
set -euo pipefail
docker-compose up -d
echo "Netdata started. Browse: http://localhost:19999"
