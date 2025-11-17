defmodule Test.Repo.Migrations.CreateOrderItems do
  use Ecto.Migration

  def change do
    create table(:order_items) do
      add :net_price, :decimal, precision: 12, scale: 2
      add :quantity, :integer
      add :net_total, :decimal, precision: 12, scale: 2
      add :total, :decimal, precision: 12, scale: 2
      add :order_id, references(:orders, on_delete: :delete_all)

      timestamps()
    end

    create index(:order_items, [:order_id])
  end
end
