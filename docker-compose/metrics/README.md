# Metrics

Docker Compose stack for monitoring, metrics collection and uptime checks.

## Services
- **node-exporter** — host system metrics on port 9100
- **cadvisor** — container resource metrics
- **telegraf** — metrics agent forwarding to InfluxDB
- **influxdb** — InfluxDB 2 time-series database
- **prometheus** — metrics scraping and storage
- **uptime-kuma** — uptime monitoring
- **glances** — system overview on port 61208

## Usage
Provide all `${...}` environment variables (folder paths, ports and InfluxDB credentials/tokens) via a `.env` file, then run `docker compose -f docker-compose.metrics.yaml up -d`.
