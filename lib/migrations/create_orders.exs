defmodule Test.Repo.Migrations.CreateOrders do
  use Ecto.Migration

  def change do
    create table(:orders) do
      add :net_total, :decimal, precision: 12, scale: 2
      add :tax, :decimal, precision: 12, scale: 2
      add :total, :decimal, precision: 12, scale: 2

      timestamps()
    end
  end
end

defp deps do
  [
    {:ecto_sql, "~> 3.0"},
    {:ecto_sqlite3, "~> 0.10"},
    {:decimal, "~> 2.0"},
    # ... other deps
  ]
end
