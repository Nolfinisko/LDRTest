defmodule Test.DataCase do
use ExUnit.CaseTemplate


using do
quote do
alias Test.Repo


import Ecto
import Ecto.Changeset
import Ecto.Query
import Test.DataCase
end
end


setup tags do
try do
:ok = Ecto.Adapters.SQL.Sandbox.checkout(Test.Repo)


unless tags[:async] do
Ecto.Adapters.SQL.Sandbox.mode(Test.Repo, {:shared, self()})
end


:ok
rescue
RuntimeError -> :ok
end
end
end
