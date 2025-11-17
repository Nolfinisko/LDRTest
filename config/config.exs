import Config


config :test, ecto_repos: [Test.Repo]

# Load environment specific config (dev/test/prod)
import_config "#{Mix.env()}.exs"
