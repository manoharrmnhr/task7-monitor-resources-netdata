# TASK 7 — Monitor System Resources Using Netdata

Objective:
Install Netdata and visualize system and app performance metrics. This repo contains Docker/Compose setup, helper scripts, and instructions to reproduce the dashboard and collect deliverables.

## What is included
- `docker-compose.yml` — starts Netdata with Docker monitoring enabled.
- `run-netdata.sh` — helper script to start Netdata via docker-compose.
- `collect-deliverable.sh` — gathers logs, process list and creates `netdata-deliverable.zip`.
- `.github/workflows/netdata-check.yml` — GitHub Action that tries to start Netdata and verify endpoint.
- `screenshots/` — place dashboard screenshot(s) here (e.g. `screenshots/dashboard.png`).
- `deliverables/` — store generated archives or logs for submission.

## Quick start (local)
1. `docker-compose up -d`
2. Visit http://localhost:19999
3. Take screenshot and save to `screenshots/dashboard.png`
4. Run `./collect-deliverable.sh` to gather logs and zip them.

## Deliverable
- `screenshots/dashboard.png` (dashboard screenshot)
- `netdata-deliverable.zip` (contains logs, docker ps, process list)

## Notes
- Mounting `/var/run/docker.sock` is required to monitor other containers.
- For remote/public access, put Netdata behind a reverse proxy and secure it.
