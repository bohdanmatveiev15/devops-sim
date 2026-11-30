-- Usage: psql -v dbase=<database-name> -f - < db/roles/legacy_reports.sql
-- <database-name>: finsim_staging on staging, finsim on prod.
-- The dbase variable is required.
DO $$
BEGIN
	IF NOT EXISTS (
		SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'legacy_reports'
		) THEN
		  CREATE ROLE legacy_reports LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
	END IF;
END
$$;
GRANT CONNECT ON DATABASE :"dbase" TO legacy_reports;
GRANT USAGE ON SCHEMA public TO legacy_reports;
GRANT SELECT (status, amount, created_at) ON public.payments TO legacy_reports;
