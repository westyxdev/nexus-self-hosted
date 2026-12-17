# Westyx Nexus Self-Hosted & BYOC

Official deployment packaging for self-hosted and Bring Your Own Cloud (BYOC) installations of **Westyx Nexus**:

- **Modular Helm Chart** (`charts/nexus`, OCI: `oci://ghcr.io/westyxdev/charts/nexus`) for Kubernetes 1.29+
- **Podman & Docker Compose Bundle** (`compose/`) for single-host deployments (< 15 minutes)
- **PostgreSQL 2-Role RLS Bootstrap** (`scripts/init-postgres-rls.sh` & `scripts/init-managed-postgres-rls.sql`)
- **Keycloak 26 Realm Template** (`keycloak/nexus-realm.template.json`)
- **Cloud Managed Presets** (`charts/nexus/examples/`) for AWS RDS/ElastiCache, GCP Cloud SQL/Memorystore, Azure PostgreSQL/Redis, and air-gapped networks

## Quick Links

- [Single-Host Podman / Docker Compose Quickstart](compose/README.md)
- [Helm Chart Values & Reference](charts/nexus/values.yaml)
- [Managed Cloud Presets](charts/nexus/examples/)

## Container Images & Cosign Verification

Public multi-architecture (`linux/amd64`, `linux/arm64`) release images are published to GitHub Container Registry on verified `vX.Y.Z` releases:

- `ghcr.io/westyxdev/nexus-server`
- `ghcr.io/westyxdev/nexus-console`

Verify image signatures with Cosign using [`cosign.pub`](cosign.pub):

```bash
cosign verify \
  --key https://raw.githubusercontent.com/westyxdev/nexus-self-hosted/main/cosign.pub \
  --insecure-ignore-tlog \
  ghcr.io/westyxdev/nexus-server:v0.21.1

cosign verify \
  --key https://raw.githubusercontent.com/westyxdev/nexus-self-hosted/main/cosign.pub \
  --insecure-ignore-tlog \
  ghcr.io/westyxdev/nexus-console:v0.19.0
```

## Licensing & Evaluation Mode

- **Packaging & scripts in this repository:** Licensed under the Apache License 2.0 (see [LICENSE](LICENSE)).
- **Westyx Nexus Server & Console images:** Proprietary commercial software. First boot without a license enters a 7-day evaluation mode (`1` tenant, `2` projects, `3` users), after which the control plane transitions to read-only until an Ed25519-signed license key (`NEXUS_LICENSE_KEY`, `NEXUS_LICENSE_FILE`, or Platform Admin UI) is applied. SDK reads and read-clamped Workload Identity Federation (WIF) token exchange remain operational.

## Critical Operational Requirements

1. **Exact encryption key format:** `NEXUS_ENCRYPTION_KEY_1` must be **exactly 32 raw bytes** (for example `openssl rand -hex 16`, which outputs 32 hex characters - never 44-character base64) and must always be paired with `NEXUS_ENCRYPTION_KEY_ACTIVE=1`.
2. **WIF session signing key:** `NEXUS_WIF_SESSION_SIGNING_KEY` must be **at least 32 bytes** (for example `openssl rand -hex 32`) in production.
3. **Never clobber secrets on upgrade:** Use `nexus.secrets.existingSecret` in Helm (or pin your generated values) so `helm upgrade` never rotates `NEXUS_ENCRYPTION_KEY_1` and renders stored secrets undecryptable.
4. **PostgreSQL session pooling & 2-role RLS:** `nexus-server` enforces a startup safety check requiring a `NOSUPERUSER NOBYPASSRLS NOINHERIT` runtime role (`nexus_app`) and **direct connections or session-mode pooling only** (transaction-mode pooling such as PgBouncer transaction mode or AWS RDS Proxy is unsupported and rejected at boot).

## Support Scope

Westyx provides support for the **Westyx Nexus software** (`nexus-server`, `nexus-console`, and the packaging templates in this repository). Customers operate and support the underlying host operating system, Kubernetes cluster, managed cloud databases/caches, identity providers, backups, and network/TLS infrastructure.
