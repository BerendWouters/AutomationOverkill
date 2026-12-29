# Applications Stack

This directory contains the docker-compose configuration for all applications in the homelab.

## Structure

- `docker-compose.applications.yaml` - Main compose file with all application services
- `.env` - Environment variables used by the services

## Usage
Provide all `${...}` environment variables (paths, secrets, `DNS_HOSTNAME`, `LETSENCRYPT_EMAIL`) via a `stack.env` file, then run `docker compose up -d`.

To start all services:
```bash
cd docker-compose/applications
docker compose up -d
```

To stop all services:
```bash
cd docker-compose/applications
docker compose down
```

## Configuration

All environment variables are defined in `.env`. Modify this file to change paths, ports, or other settings.

## Notes

- Services are configured to use Traefik as a reverse proxy
- All services depend on the `reverse-proxy` service
- Volumes are mapped to local directories for persistent data storage
