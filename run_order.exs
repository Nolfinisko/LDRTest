# Start the application
Application.ensure_all_started(:logger)
Application.ensure_all_started(:ecto)
Application.ensure_all_started(:ecto_sql)

# Only start Repo if not already started
case Test.Repo.start_link(pool_size: 1) do
  {:ok, _} -> :ok
  {:error, {:already_started, _}} -> :ok
  error -> error
end

Process.sleep(100)

alias Test.Orders
alias Test.Orders.{Order, OrderItem, OrderCalculator}
alias Decimal, as: D

# Create order data
order = %Order{
  items: [
    %OrderItem{net_price: D.new("100.00"), quantity: 2},
    %OrderItem{net_price: D.new("50.00"), quantity: 1}
  ]
}

# Calculate the order
result = OrderCalculator.calculate_order(order, 23)

IO.puts("\n\n=== FINAL RESULT ===")
IO.inspect(result, label: "Final Order")

# Save to database
IO.puts("\n=== SAVING TO DATABASE ===")
case Orders.create_order(%{
  items: [
    %{net_price: D.new("100.00"), quantity: 2},
    %{net_price: D.new("50.00"), quantity: 1}
  ]
}, 23) do
  {:ok, saved_order} ->
    IO.puts("✓ Order saved successfully!")
    IO.inspect(saved_order, label: "Saved Order")
  {:error, reason} ->
    IO.puts("✗ Error saving order: #{inspect(reason)}")
end

# Verify data in database
IO.puts("\n=== VERIFICATION: Orders in Database ===")
#all_orders = Test.Repo.all(Test.Orders.Order) |> Test.Repo.preload(:items)
all_orders = Test.Repo.aggregate(Order, :count, :id)
IO.inspect(all_orders, label: "All Orders")
