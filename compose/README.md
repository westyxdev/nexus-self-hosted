# Single-Host Podman / Docker Compose Quickstart

Deploy Westyx Nexus on a single Linux host with Podman Compose or Docker Compose in under 15 minutes.

## Prerequisites

- Podman (`>= 4.9` with `podman compose`) or Docker Engine (`>= 24` with `docker compose`)
- `openssl` for generating cryptographic keys

## 1. Generate Secrets

From the repository root:

```sh
./scripts/generate-secrets.sh compose/.env
```

This creates `compose/.env` (`chmod 0600`) with:

- An exact 32-byte `NEXUS_ENCRYPTION_KEY_1` (`openssl rand -hex 16`) and `NEXUS_ENCRYPTION_KEY_ACTIVE=1`
- A 64-byte `NEXUS_WIF_SESSION_SIGNING_KEY` (`openssl rand -hex 32`)
- Random passwords for PostgreSQL (`postgres` owner role + `nexus_app` non-superuser RLS runtime role), Valkey, and Keycloak

Back up `NEXUS_ENCRYPTION_KEY_1` securely. Losing or rotating it without re-encryption renders stored secrets undecryptable.

The server and console images are versioned independently in `compose/.env` via `NEXUS_SERVER_VERSION` (default `0.25.0`) and `NEXUS_CONSOLE_VERSION` (default `0.19.2`).

## 2. Start the Stack

### Podman Compose

```sh
podman compose -f compose/compose.yaml --env-file compose/.env up -d
```

### Docker Compose

```sh
docker compose -f compose/compose.yaml --env-file compose/.env up -d
```

Default loopback endpoints:

- **Console:** `http://localhost:8080`
- **API:** `http://localhost:8081`
- **Keycloak:** `http://localhost:8180` (realm `westyx-nexus`)

## 3. Optional HTTPS Reverse Proxy (`--profile proxy`)

To terminate TLS automatically with Caddy (`80`/`443`), update `NEXUS_PUBLIC_URL`, `NEXUS_API_BASE_URL`, `NEXUS_KEYCLOAK_URL`, `NEXUS_ALLOWED_ORIGINS`, `NEXUS_CSP_*`, and `NEXUS_*_HOST` in `compose/.env` to your HTTPS domains, set `NEXUS_TRUSTED_PROXIES` to your Compose network CIDR (or reverse-proxy IP), then run:

```sh
docker compose -f compose/compose.yaml --env-file compose/.env --profile proxy up -d
```

Note: `compose/Caddyfile` blocks `/admin*` and `/realms/master*` on the public auth host; use SSH port-forwarding to `127.0.0.1:8180` to access the Keycloak Admin Console.

## 4. Custom Root CA & License File

Place custom Root CA certificates (`ca-bundle.crt`) or your Ed25519 license (`license.lic`) inside `compose/certs/` (mounted read-only at `/etc/nexus/certs` inside `nexus-server`) and set in `compose/.env`:

```sh
NEXUS_CA_BUNDLE_FILE=/etc/nexus/certs/ca-bundle.crt
NEXUS_LICENSE_FILE=/etc/nexus/certs/license.lic
```

Alternatively, paste the `nxlic1...` token directly in the Platform Admin UI or set `NEXUS_LICENSE_KEY`.

## 5. Keycloak Realm Secret Rotation

Keycloak's `--import-realm` skips existing realms on subsequent restarts. If you rotate `NEXUS_KC_ADMIN_CLIENT_SECRET` in `compose/.env` after first boot, update the client secret inside Keycloak with `kcadm.sh` as well.

Because the `keycloak` container runs with a read-only root filesystem, pass `--config /tmp/kcadm.config` and load `compose/.env` in your shell first:

```sh
set -a
. compose/.env
set +a

docker compose -f compose/compose.yaml exec keycloak \
  /opt/keycloak/bin/kcadm.sh config credentials \
  --config /tmp/kcadm.config \
  --server http://127.0.0.1:8080 --realm master \
  --user "${KC_BOOTSTRAP_ADMIN_USERNAME:-admin}" \
  --password "$KC_BOOTSTRAP_ADMIN_PASSWORD"

CLIENT_UUID="$(docker compose -f compose/compose.yaml exec -T keycloak \
  /opt/keycloak/bin/kcadm.sh get clients \
  --config /tmp/kcadm.config \
  -r "${NEXUS_KC_REALM:-westyx-nexus}" \
  -q clientId="${NEXUS_KC_ADMIN_CLIENT_ID:-nexus-backend-admin}" \
  --fields id --format csv --noquotes | tr -d '\r')"

docker compose -f compose/compose.yaml exec keycloak \
  /opt/keycloak/bin/kcadm.sh update "clients/${CLIENT_UUID}" \
  --config /tmp/kcadm.config \
  -r "${NEXUS_KC_REALM:-westyx-nexus}" \
  -s secret="$NEXUS_KC_ADMIN_CLIENT_SECRET"
```

*(Replace `docker compose` with `podman compose` if using Podman.)* Then recreate `nexus-server` so it picks up the updated `NEXUS_KC_ADMIN_CLIENT_SECRET`:

```sh
docker compose -f compose/compose.yaml --env-file compose/.env up -d nexus-server
```

To apply the bundled `westyx` login and email theme on an existing installation (where `--import-realm` skipped the already-initialized realm):

```sh
docker compose -f compose/compose.yaml exec keycloak \
  /opt/keycloak/bin/kcadm.sh update "realms/${NEXUS_KC_REALM:-westyx-nexus}" \
  --config /tmp/kcadm.config \
  -s loginTheme=westyx -s emailTheme=westyx
```
