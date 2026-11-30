DO $$
BEGIN
	IF NOT EXISTS (
		SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'legacy_reports'
		) THEN
		  CREATE ROLE legacy_reports LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
	END IF;
END
$$;
