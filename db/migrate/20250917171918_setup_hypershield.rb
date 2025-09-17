class SetupHypershield < ActiveRecord::Migration[8.1]
  def up
    # Identify the role that runs your migrations (the connected DB user)
    migrations_role = select_value("SELECT CURRENT_USER")
    reader_password = Rails.application.credentials.dig(:hypershield, :reader_password)

    # 1) Create schema (idempotent)
    execute <<~SQL
      CREATE SCHEMA IF NOT EXISTS hypershield;
    SQL

    # 2) Create the reader role if missing (LOGIN is optional—keep if you plan to connect as this role)
    execute <<~SQL
      DO $$
      BEGIN
        IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'reader') THEN
          CREATE ROLE reader LOGIN PASSWORD '#{reader_password}';
        ELSE
          ALTER ROLE reader WITH PASSWORD '#{reader_password}';
        END IF;
      END
      $$;
    SQL

    dbname = connection.current_database

    # 3) Baseline privileges for the reader
    execute "GRANT CONNECT ON DATABASE #{PG::Connection.quote_ident(dbname)} TO reader;"
    execute "GRANT USAGE   ON SCHEMA hypershield TO reader;"
    execute "GRANT SELECT  ON ALL TABLES    IN SCHEMA hypershield TO reader;"
    execute "ALTER DEFAULT PRIVILEGES IN SCHEMA hypershield GRANT SELECT ON TABLES TO reader;"

    # 4) Docs-recommended default privileges: when *migrations_role* creates tables in `hypershield`,
    #    `reader` should automatically get SELECT.
    execute <<~SQL
      ALTER DEFAULT PRIVILEGES FOR ROLE #{PG::Connection.quote_ident(migrations_role)}
      IN SCHEMA hypershield
      GRANT SELECT ON TABLES TO reader;
    SQL

    # 5) Keep public in search_path for functions, but prefer hypershield first for reads
    execute "ALTER ROLE reader SET search_path TO hypershield, public;"
  end

  def down
    # Revert in the opposite order; CASCADE drops objects in hypershield if you used it for views/materializations
    execute "DROP SCHEMA IF EXISTS hypershield CASCADE;"
    execute "DROP ROLE IF EXISTS reader;"
  end

end
