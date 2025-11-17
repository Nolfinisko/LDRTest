ExUnit.start()

# Only configure sandbox if the repo is started
try do
  Ecto.Adapters.SQL.Sandbox.mode(Test.Repo, :manual)
rescue
  RuntimeError -> :ok
end

# Load support helpers (DataCase, etc.)
Path.wildcard(Path.join(__DIR__, "support/**/*.ex"))
|> Enum.each(&Code.require_file/1)
