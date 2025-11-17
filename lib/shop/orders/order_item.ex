defmodule Test.Orders.OrderItem do
use Ecto.Schema
import Ecto.Changeset


alias Test.Orders.Order


schema "order_items" do
field :net_price, :decimal
field :quantity, :integer
field :net_total, :decimal
field :total, :decimal


belongs_to :order, Order


timestamps()
end


def changeset(order_item, attrs) do
order_item
|> cast(attrs, [:net_price, :quantity, :net_total, :total, :order_id])
|> validate_required([:net_price, :quantity])
end
end
