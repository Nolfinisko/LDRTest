# Start the application in the background for query access
Application.ensure_all_started(:logger)
Application.ensure_all_started(:ecto)
Application.ensure_all_started(:ecto_sql)

# Manually start the Repo, handle if already started
case Test.Repo.start_link(pool_size: 1) do
  {:ok, _} -> :ok
  {:error, {:already_started, _}} -> :ok
  error -> error
end

# Give it a moment to connect
Process.sleep(100)

# Query all tables
result = Ecto.Adapters.SQL.query!(Test.Repo, "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name", [])
IO.puts("\n=== Tables in database ===")
IO.inspect(result, label: "Result")

# Also show schema_migrations to see if migrations were run
migrations_result = Ecto.Adapters.SQL.query!(Test.Repo, "SELECT version, inserted_at FROM schema_migrations ORDER BY version DESC", [])
IO.inspect(migrations_result, label: "\nMigrations")
