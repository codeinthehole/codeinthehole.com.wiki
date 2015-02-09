## Useful commands:

Show privileges for user:

    select * from information_schema.role_table_grants where grantee='%s';

Grant privileges needed for pg_dump user:

    GRANT SELECT ON ALL TABLES IN SCHEMA public to %s;
    GRANT SELECT ON ALL SEQUENCES IN SCHEMA public to %s;
    ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO %s;
    ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON SEQUENCES TO %s;

To get CSV output in psql:

    \f ','
    \a
    select * from ...

To take a backup of rows being deleted use:

    \copy ( select * from $table where id in ( ... ) ) to '/tmp/backup.csv'

which can be restored with:

    \copy $table from '/tmp/backup.csv'
