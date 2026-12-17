#!/bin/sh
# Idempotent PostgreSQL 2-role RLS bootstrap for bundled PostgreSQL 18 containers.
# Mount at /docker-entrypoint-initdb.d/01-init-rls.sh; executes as $POSTGRES_USER (superuser).
set -eu

if [ -z "${NEXUS_APP_DB_PASSWORD:-}" ]; then
  echo "error: NEXUS_APP_DB_PASSWORD must be set" >&2
  exit 1
fi

APP_USER="${NEXUS_APP_DB_USER:-nexus_app}"
OWNER_USER="${POSTGRES_USER:-postgres}"
DB_NAME="${POSTGRES_DB:-nexus}"

psql -v ON_ERROR_STOP=1 \
  --username "$OWNER_USER" \
  --dbname "$DB_NAME" \
  -v app_user="$APP_USER" \
  -v owner_user="$OWNER_USER" \
  -v db_name="$DB_NAME" \
  -v app_password="$NEXUS_APP_DB_PASSWORD" <<'EOSQL'
SELECT format(
  'CREATE ROLE %I WITH LOGIN PASSWORD %L NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOREPLICATION NOBYPASSRLS',
  :'app_user',
  :'app_password'
)
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = :'app_user')
\gexec

SELECT format(
  'ALTER ROLE %I WITH LOGIN PASSWORD %L NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOREPLICATION NOBYPASSRLS',
  :'app_user',
  :'app_password'
)
\gexec

SELECT format('GRANT CONNECT ON DATABASE %I TO %I', :'db_name', :'app_user')
\gexec

SELECT format('GRANT USAGE ON SCHEMA public TO %I', :'app_user')
\gexec

SELECT format('GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO %I', :'app_user')
\gexec

SELECT format('GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO %I', :'app_user')
\gexec

SELECT format('GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO %I', :'app_user')
\gexec

SELECT format('REVOKE ALL ON TABLE public.schema_migrations FROM %I', :'app_user')
WHERE to_regclass('public.schema_migrations') IS NOT NULL
\gexec

SELECT format(
  'ALTER DEFAULT PRIVILEGES FOR ROLE %I IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO %I',
  :'owner_user',
  :'app_user'
)
\gexec

SELECT format(
  'ALTER DEFAULT PRIVILEGES FOR ROLE %I IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO %I',
  :'owner_user',
  :'app_user'
)
\gexec

SELECT format(
  'ALTER DEFAULT PRIVILEGES FOR ROLE %I IN SCHEMA public GRANT EXECUTE ON FUNCTIONS TO %I',
  :'owner_user',
  :'app_user'
)
\gexec
EOSQL
