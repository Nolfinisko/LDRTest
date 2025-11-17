defmodule Test.Orders.OrderCalculator do
alias Test.Orders.{Order, OrderItem}
alias Decimal, as: D


def calculate_order(%Order{items: items} = order, tax_rate_percent) do
  #IO.inspect(order, label: "Order")
  #IO.inspect(tax_rate_percent, label: "Tax Rate Percent")
  tax_rate = D.div(D.new(tax_rate_percent), D.new(100))
  IO.inspect(tax_rate, label: "Tax Rate")


updated_items =
Enum.map(items, fn %OrderItem{} = item ->
  #IO.inspect(item, label: "Processing Item")
  net_total = D.mult(item.net_price, D.new(item.quantity))
  tax = D.mult(net_total, tax_rate)
  total = D.add(net_total, tax)
  #IO.inspect(net_total, label: "  Net Total")
  #IO.inspect(tax, label: "  Tax")
  #IO.inspect(total, label: "  Total")


  %OrderItem{
    item
    | net_total: D.round(net_total, 2),
      total: D.round(total, 2)
  }
end)
#IO.inspect(updated_items, label: "Updated Items")
order_net_total =
updated_items
|> Enum.map(& &1.net_total)
|> Enum.reduce(D.new(0), &D.add/2)
#IO.inspect(order_net_total, label: "Order Net Total")

order_tax = D.mult(order_net_total, tax_rate)
#IO.inspect(order_tax, label: "Order Tax")
order_total = D.add(order_net_total, order_tax)
#IO.inspect(order_total, label: "Order Total")


%Order{
order
| items: updated_items,
net_total: D.round(order_net_total, 2),
tax: D.round(order_tax, 2),
total: D.round(order_total, 2)
}
end
end
