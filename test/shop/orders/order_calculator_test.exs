defmodule Test.Orders.OrderCalculatorTest do
use ExUnit.Case, async: true


alias Test.Orders.{Order, OrderItem, OrderCalculator}
alias Decimal, as: D


test "calculates order and items costs correctly" do
order = %Order{
items: [
%OrderItem{net_price: D.new("100.00"), quantity: 2},
%OrderItem{net_price: D.new("50.00"), quantity: 1}
]
}


result = OrderCalculator.calculate_order(order, 23)


assert result.net_total == D.new("250.00")
assert result.tax == D.new("57.50")
assert result.total == D.new("307.50")


[item1, item2] = result.items


assert item1.net_total == D.new("200.00")
assert item1.total == D.new("246.00")


assert item2.net_total == D.new("50.00")
assert item2.total == D.new("61.50")
end
end
