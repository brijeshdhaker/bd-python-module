
# 
```bash
-$  /bin/psql -h postgresql.sandbox.net -p 5432 -U postgres postgres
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

--- list all tables in the current database using your search_path
\dt: 

-- list all tables in the current database regardless your search_path
\dt *.: 

\dn+ --list schemas

postgres=# DROP DATABASE testdb;

```