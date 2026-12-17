-- Managed PostgreSQL 2-Role RLS Bootstrap Template
-- Compatible with AWS RDS, GCP Cloud SQL, and Azure PostgreSQL Flexible Server (PG 16+).
--
-- IMPORTANT REQUIREMENTS:
-- 1. Connect AS the database owner / migration role (the same role used in MIGRATE_DATABASE_URL)
--    so ALTER DEFAULT PRIVILEGES applies to tables created by migrations.
-- 2. Direct connections or SESSION-mode pooling ONLY. Transaction-mode pooling (PgBouncer
--    transaction mode, AWS RDS Proxy) breaks session advisory locks and RLS GUCs and is
--    rejected at startup by nexus-server.
-- 3. Replace 'REPLACE_WITH_STRONG_PASSWORD' before executing, and adjust database name 'nexus'
--    below if your managed database uses a different name.

-- 1. Create dedicated non-owner runtime role (NOSUPERUSER NOBYPASSRLS NOINHERIT)
DO $$
DECLARE
  app_password text := 'REPLACE_WITH_STRONG_PASSWORD';
BEGIN
  IF app_password = 'REPLACE_WITH_STRONG_PASSWORD' OR length(trim(app_password)) = 0 THEN
    RAISE EXCEPTION 'Replace REPLACE_WITH_STRONG_PASSWORD before running init-managed-postgres-rls.sql';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_app') THEN
    EXECUTE format(
      'CREATE ROLE nexus_app WITH LOGIN PASSWORD %L NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOREPLICATION NOBYPASSRLS',
      app_password
    );
  END IF;
END
$$;

-- 2. Grant database and schema access
GRANT CONNECT ON DATABASE nexus TO nexus_app;
GRANT USAGE ON SCHEMA public TO nexus_app;

-- 3. Grant DML on existing objects (if re-running after migrations)
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO nexus_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO nexus_app;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO nexus_app;

-- 4. Keep migration tracking table owned and writable only by the migration role
DO $$
BEGIN
  IF to_regclass('public.schema_migrations') IS NOT NULL THEN
    REVOKE ALL ON TABLE public.schema_migrations FROM nexus_app;
  END IF;
END
$$;

-- 5. Apply default privileges for future tables/sequences/functions created by the connected owner role.
--    Run this connected as the migration role (MIGRATE_DATABASE_URL).
ALTER DEFAULT PRIVILEGES IN SCHEMA public
  GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO nexus_app;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
  GRANT USAGE, SELECT ON SEQUENCES TO nexus_app;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
  GRANT EXECUTE ON FUNCTIONS TO nexus_app;
