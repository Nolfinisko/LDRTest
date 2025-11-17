defmodule Test.Orders.Order do
	use Ecto.Schema
	import Ecto.Changeset

	alias Test.Orders.OrderItem

	schema "orders" do
		field :net_total, :decimal
		field :tax, :decimal
		field :total, :decimal

		has_many :items, OrderItem

		timestamps()
	end

	def changeset(order, attrs) do
		order
		|> cast(attrs, [:net_total, :tax, :total])
		|> validate_required([:net_total, :tax, :total])
	end
end
