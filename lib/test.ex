defmodule OrderCalculator do
  alias Decimal, as: D

  defmodule OrderItem do
    defstruct [:net_price, :quantity, :net_total, :total]
  end

  defmodule Order do
    defstruct [:items, :net_total, :tax, :total]
  end

  def calculate_order(%Order{items: items}, tax_rate_percent) do
    tax_rate = D.div(D.new(tax_rate_percent), D.new(100))

    updated_items =
      Enum.map(items, fn %OrderItem{} = item ->
        net_total = D.mult(item.net_price, D.new(item.quantity))
        tax = D.mult(net_total, tax_rate)
        total = D.add(net_total, tax)

        %OrderItem{
          item
          | net_total: D.round(net_total, 2),
            total: D.round(total, 2)
        }
      end)

    order_net_total =
      updated_items
      |> Enum.map(& &1.net_total)
      |> Enum.reduce(D.new(0), &D.add/2)

    order_tax = D.mult(order_net_total, tax_rate)
    order_total = D.add(order_net_total, order_tax)

    %Order{
      items: updated_items,
      net_total: D.round(order_net_total, 2),
      tax: D.round(order_tax, 2),
      total: D.round(order_total, 2)
    }
  end
end
