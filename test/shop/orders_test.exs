defmodule Test.OrdersTest do
  use Test.DataCase, async: false

  alias Test.Orders
  alias Decimal, as: D

  test "creates order with items and calculated totals" do
    {:ok, order} =
      Orders.create_order(
        %{
          items: [
            %{net_price: D.new("100.00"), quantity: 2},
            %{net_price: D.new("50.00"), quantity: 1}
          ]
        },
        23
      )

    assert order.net_total == D.new("250.00")
    assert order.tax == D.new("57.50")
    assert order.total == D.new("307.50")
    assert length(order.items) == 2
  end
end
