#!/usr/bin/env bash

# psql -v ON_ERROR_STOP=1 --host postgres.sandbox.net --username "postgres" --dbname "postgres"
# set -e

psql -v ON_ERROR_STOP=1 --host $POSTGRES_HOST --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
	
	-- create database
	-- CREATE DATABASE IF NOT EXISTS dvdrental;
	SELECT 'CREATE DATABASE dvdrental' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'dvdrental')\gexec

	-- create role
	CREATE ROLE pgdbo SUPERUSER;
	-- CREATE ROLE pgdbo SUPERUSER LOGIN PASSWORD '$POSTGRES_ADMIN_PASSWORD';
	-- ALTER USER pgdbo NOSUPERUSER;

	-- enable login and set/update password:
	-- ALTER ROLE pgdbo WITH LOGIN PASSWORD '$PGPASSWORD';
	-- ALTER ROLE pgdbo WITH LOGIN;
	
	CREATE ROLE t692798 LOGIN PASSWORD '$PGPASSWORD';

	-- grants to the role 	
	GRANT CONNECT ON DATABASE appdb TO pgdbo;
	GRANT USAGE ON SCHEMA public TO pgdbo;
	GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO pgdbo;

	-- For tables created later, set default privileges as the role that creates them
	ALTER DEFAULT PRIVILEGES IN SCHEMA public
	GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO pgdbo;

	IF NOT EXISTS (SELECT FROM pg_catalog.pg_role WHERE rolname = 'pgadmin' ) THEN
		
		CREATE ROLE pgadmin WITH
		LOGIN
		SUPERUSER
		CREATEDB
		CREATEROLE
		INHERIT
		REPLICATION
		BYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD '$POSTGRES_ADMIN_PASSWORD';

		-- comments
		COMMENT ON ROLE pgadmin IS 'pgadmin';

	END IF;

	-- user
	SELECT 'CREATE USER t692798 WITH PASSWORD ''$POSTGRES_ADMIN_PASSWORD'''
	WHERE NOT EXISTS (SELECT FROM pg_catalog.pg_role WHERE rolname = 'pgadmin')\gexec;

	IF NOT EXISTS (SELECT FROM pg_catalog.pg_role WHERE rolname = 't692798' ) THEN
	
		-- Grant all access to user
		GRANT ALL PRIVILEGES ON DATABASE dvdrental TO t692798;
		
		-- Grant connect database to user
		GRANT CONNECT ON DATABASE dvdrental TO t692798;
		
		-- Grant connect schema to user
		GRANT USAGE ON SCHEMA public TO t692798;
		
		-- Grant read access to all existing tables
		GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO t692798;
		
		-- Grant full access to all existing tables
		-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO t692798;

	END IF;

EOSQL

# psql -U postgres -tc "SELECT 1 FROM pg_database WHERE datname = 'dvdrental'" | grep -q 1 || psql -U postgres -c "CREATE DATABASE dvdrental"

# DO $$
# BEGIN
#    IF NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = 'dvdrental') THEN
#        PERFORM dblink_exec('dbname=postgres', 'CREATE DATABASE dvdrental');
#    END IF;
# END $$;

# sudo -u postgres psql -c 'SHOW hba_file;'