defmodule Test.Orders do
import Ecto.Query, warn: false
alias Test.Repo
alias Test.Orders.{Order, OrderItem, OrderCalculator}


@doc """
Create an order with items. `attrs` should be a map with :items list of maps
%{net_price: Decimal, quantity: integer}.
"""
def create_order(attrs, tax_rate_percent) do
order =
%Order{items: build_order_items(attrs[:items] || [])}
|> OrderCalculator.calculate_order(tax_rate_percent)


Repo.transaction(fn ->
{:ok, inserted_order} =
%Order{}
|> Order.changeset(%{
net_total: order.net_total,
tax: order.tax,
total: order.total
})
|> Repo.insert()


Enum.each(order.items, fn item ->
%OrderItem{}
|> OrderItem.changeset(%{
net_price: item.net_price,
quantity: item.quantity,
net_total: item.net_total,
total: item.total,
order_id: inserted_order.id
})
|> Repo.insert!()
end)


inserted_order |> Repo.preload(:items)
end)
end


defp build_order_items(items) do
Enum.map(items, fn item ->
%OrderItem{net_price: item[:net_price], quantity: item[:quantity]}
end)
end
end
