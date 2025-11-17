import Config


config :test, Test.Repo,
  database: Path.expand("../priv/repo/dev.sqlite3", __DIR__),
  pool_size: 10
