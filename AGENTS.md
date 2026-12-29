# AGENTS.md

## What this repo is
Homelab infrastructure-as-config, not an application: Docker Compose stacks, a few helper scripts, and an Arduino sketch. There is no build, test, lint, or typecheck suite.

## Layout
- `docker-compose/{applications,internal,metrics,portainer}/docker-compose.yaml` — four independent stacks, each with a `README.md` listing its services. No root-level compose file.
- `.github/workflows/proxy.yml` — CI compose validation (dry-run of `applications` only, using inline env vars); `.github/workflows/arduino.yml` — compiles `Arduino/`. Both trigger on push/PR to `main` only.
- `.github/dependabot.yml` and `renovate.json` — automated Docker image updates.
- `configuration/` and `CopySD/copy.ps1` — stale/unused per root `README.md`.

## Verification
- `docker compose -f docker-compose/<stack>/docker-compose.yaml config --quiet` from that stack's folder (`docker compose config --quiet`) is the only local compose check.
- All `${...}` variables are runtime-only (no committed `.env`). Unset vars used in volume/ports entries cause `invalid spec: :/...: empty section between colons` — supply dummy values when validating (`.github/workflows/proxy.yml` has a partial template for `applications`; newer `ADVENTURELOG_*`, `WANDERER_*`, `IMMICH_DB_*`, `LETSENCRYPT_EMAIL` still need values to avoid warnings).
- `-f` with other paths works, but running inside the stack folder lets Compose pick up `docker-compose.yaml` and a local `.env` automatically.

## Gotchas
- When adding/moving/renaming a compose file, update all three references: `README.md` links, `.github/workflows/proxy.yml` `compose-file`, and both `.github/dependabot.yml` `directories` and `renovate.json` `matchFileNames` (Dependabot does not scan recursively).
- `renovate.json` has duplicate `packageRules` keys; JSON parsers keep only the last one, so the `linuxserver/transmission`, `linuxserver/heimdall`, `jellyfin/jellyfin` semver rule is currently shadowed. Merge into a single `packageRules` array if editing rules.
- Traefik sets `--core.defaultRuleSyntax=v2`; services opt in via `traefik.enable: "true"` labels using `${DNS_HOSTNAME}`, HTTP→HTTPS redirect middleware, and the `myresolver` ACME resolver.
- Image tags are pinned intentionally (avoid `:latest`); host/device mounts (`/dev/dri`, `/dev/ttyUSB0`, `/var/run/docker.sock`, `/run/dbus`) and `network_mode: host` services are load-bearing for media transcoding and home automation.
