#!/usr/bin/env bash
set -euo pipefail
OUTDIR="$PWD/deliverable"
mkdir -p "$OUTDIR/screenshots" "$OUTDIR/logs"
# Save docker logs
docker logs netdata > "$OUTDIR/logs/netdata-docker-logs.txt" 2>&1 || echo "docker logs failed" > "$OUTDIR/logs/netdata-docker-logs.txt"
# Try to read container internal log
docker exec netdata sh -c 'cat /var/log/netdata/error.log' > "$OUTDIR/logs/netdata-error.log" 2>&1 || echo "could not read internal log" > "$OUTDIR/logs/netdata-error.log"
# Save docker ps and process list
docker ps --no-trunc > "$OUTDIR/logs/docker-ps.txt"
ps aux > "$OUTDIR/logs/processes.txt"
# Copy any screenshot added
if [ -f screenshots/dashboard.png ]; then
  cp screenshots/dashboard.png "$OUTDIR/screenshots/dashboard.png"
fi
# Create zip
ZIPNAME="$PWD/netdata-deliverable.zip"
cd "$OUTDIR" && zip -r "$ZIPNAME" ./*
echo "Created: $ZIPNAME"
