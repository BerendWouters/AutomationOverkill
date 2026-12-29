# Portainer

Docker Compose stack for Portainer Community Edition, the container management UI.

## Services
- **portainer** — `portainer/portainer-ce` on port 9000 with access to the Docker socket and `${PORTAINER_FOLDER_DATA}` / `${PORTAINER_FOLDER_SHARED}` volumes

## Usage
Provide `PORTAINER_FOLDER_DATA` and `PORTAINER_FOLDER_SHARED` via a `.env` file, then run `docker compose -f docker-compose.portainer.yaml up -d`.
