# Applications

Docker Compose stack for the main self-hosted applications. Most services are exposed through the `reverse-proxy` (Traefik) with HTTP-to-HTTPS redirects and Let's Encrypt certificates (`myresolver`), using `${DNS_HOSTNAME}` for host rules.

## Services
- **reverse-proxy** — Traefik v3 reverse proxy with Docker provider, ACME HTTP challenge, Prometheus metrics and healthcheck
- **sonarr**, **radarr**, **prowlarr**, **bazarr**, **jellyseerr** — TV/movie automation, indexer aggregation, subtitles and request management
- **jellyfin** — media server with hardware transcoding via `/dev/dri`
- **audiobookshelf** — audiobook and podcast server
- **homeassistant** — home automation, with `/dev/ttyUSB0` and UDP 5683
- **homarr**, **heimdall** — dashboard / startpage
- **grafana** — metrics visualization
- **it-tools** — collection of developer/IT utilities
- **babybuddy** — baby tracking
- **wanderer-search**, **wanderer-db**, **wanderer-web** — travel/trip planning with Meilisearch and PocketBase
- **immich-server**, **immich-database**, **immich-redis** — photo and video backup with PostgreSQL (pgvector) and Valkey, plus `/dev/dri` hardware acceleration
- **adventurelog_web**, **adventurelog_server**, **adventurelog_db** — travel log with PostGIS
- **tribu-backend**, **tribu-frontend**, **tribu-postgres**, **tribu-valkey** — CalDAV/CardDAV groupware with PostgreSQL and Valkey

## Usage
Provide all `${...}` environment variables (paths, secrets, `DNS_HOSTNAME`, `LETSENCRYPT_EMAIL`) via a `.env` file, then run `docker compose -f docker-compose.applications.yaml up -d`.
