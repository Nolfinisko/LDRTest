defmodule OrderCalculatorTest do
  use ExUnit.Case

  setup do
    Test.Application.start(:normal, [])
    :ok
  end

  test "calculate_order with sample data" do
    alias OrderCalculator.{Order, OrderItem}

    order = %Order{
      items: [
        %OrderItem{net_price: Decimal.new("100.00"), quantity: 2},
        %OrderItem{net_price: Decimal.new("50.00"), quantity: 1}
      ]
    }

    result = OrderCalculator.calculate_order(order, 23)

    # Verify result is an Order struct with calculated values
    assert is_struct(result, OrderCalculator.Order)
    assert result.total > 0
  end
end
