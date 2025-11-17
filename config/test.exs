import Config


config :test, Test.Repo,
  database: Path.expand("../priv/repo/test.sqlite3", __DIR__),
  pool: Ecto.Adapters.SQL.Sandbox
