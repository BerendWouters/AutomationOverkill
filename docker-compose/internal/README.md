# Internal

Docker Compose stack for internal services that are mostly accessed directly on the LAN rather than through Traefik.

## Services
- **transmission** — BitTorrent client with download folders for TV shows and movies
- **adguard** — AdGuard Home DNS/DHCP server
- **mosquitto** — MQTT broker (ports 1883, 8883, 9001)
- **esphome** — ESPHome dashboard for managing ESP devices
- **node_red** — Node-RED automation flows
- **unpackerr** — extracts completed downloads and notifies Sonarr
- **music_assistant** — Music Assistant server (host networking)
- **odin** — custom `ghcr.io/berendwouters/odin` service
- **frigg-api**, **frigg-processor**, **mongo**, **mongo-express** — custom Frigg track processing stack backed by MongoDB
- **meshtastic_web** — Meshtastic web client
- **matter-server** — Matter/Thread bridge with host networking and Bluetooth via D-Bus
- **faster-whisper** — Whisper speech-to-text service using Wyoming protocol
- **piper** — Neural text to speech system using Wyoming protocol

## Usage
Provide all `${...}` environment variables (folder paths, credentials, API keys) via a `.env` file, then run `docker compose up -d`.
