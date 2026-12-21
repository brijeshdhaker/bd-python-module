# Installation pgAdmin4

```bash
#
# Setup the repository
#

# Install the public key for the repository (if not done previously):
curl -fsS https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo gpg --dearmor --yes -o /etc/apt/keyrings/packages-pgadmin-org.gpg

# Create the repository configuration file:
sudo tee /etc/apt/sources.list.d/pgadmin4.sources > /dev/null <<EOF
Types: deb
URIs: https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(. /etc/os-release && echo ${UBUNTU_CODENAME:-$VERSION_CODENAME})
Suites: pgadmin4
Components: main
Signed-By: /etc/apt/keyrings/packages-pgadmin-org.gpg
EOF

# Remove the configuration file used by older versions of these instructions, if present, and update:
sudo rm -f /etc/apt/sources.list.d/pgadmin4.list
sudo apt update

#
# Install pgAdmin
#

# Install for both desktop and web modes:
sudo apt install pgadmin4

# Install for desktop mode only:
sudo apt install pgadmin4-desktop

# Install for web mode only:
sudo apt install pgadmin4-web

# Configure the webserver, if you installed pgadmin4-web:
sudo /usr/pgadmin4/bin/setup-web.sh

```

# login paSSW0rd 
```bash
psql -h postgres.sandbox.net -p 5432 -U postgres postgres

psql -h postgres.sandbox.net -p 5432 -U postgres sandboxdb

psql -h postgres.sandbox.net -p 5432 -U postgres dvdrental

```

# list schemas
```sqlite-psql
postgres-# \l
```

# List tables
```sqlite-psql
postgres-# \dt

postgres=# \c testdb;

--- list all databases
\list or \l: 

--- connect to a certain database
\c <db name>: 

-- list tables and views
\d

--- list all tables in the current database using your search_path
\dt: 

-- list all tables in the current database regardless your search_path
\dt *.: 
\dt+

\dn+ --list schemas

postgres=# DROP DATABASE testdb;

\q --quit

```
# Export Dump
```bash

YYYYMMDD=`(date "+%Y%m%d")`
pg_dump -h postgres.sandbox.net -U pgadmin -d sandboxdb -f /home/brijeshdhaker/IdeaProjects/bd-python-module/conf/postgres/pg_dump_${YYYYMMDD}.sql

# compress 
pg_dump -h postgres.sandbox.net -U pgadmin -d sandboxdb -Fc -b -v -f /home/brijeshdhaker/IdeaProjects/bd-python-module/conf/postgres/pg_dump_${YYYYMMDD}.sql

```
# Import Dump
```bash

psql -h postgres.sandbox.net -U pgadmin -d sandboxdb -f /home/brijeshdhaker/IdeaProjects/bd-python-module/conf/postgres/postgres.sql

# *.taz,*.zip
pg_restore -U pgadmin -d sandboxdb -v /path/dump.backup

pg_restore -h postgres.sandbox.net -U pgadmin -d dvdrental /home/brijeshdhaker/IdeaProjects/bd-python-module/conf/postgres/dvdrental.tar

```
