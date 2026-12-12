defmodule BoutiqueInventory do
  def sort_by_price(inventory) do
    Enum.sort_by(inventory, fn x -> x[:price] end, :asc)
  end

  def with_missing_price(inventory) do
    Enum.filter(inventory, fn x -> is_nil(x[:price]) end)
  end

  def update_names(inventory, old_word, new_word) do
    Enum.map(inventory, fn x ->  %{x | name: String.replace(x[:name], old_word, new_word)} end)
  end

  def increase_quantity(item, count) do
    quantity = item[:quantity_by_size]
    if quantity == %{} do
      item
    else
      %{item | quantity_by_size: 
        quantity
        |> Enum.map(fn {size, cur} -> {size, cur + count} end)
        |> Enum.into(%{})
      }
    end
  end

  def total_quantity(item) do
    quantity = item[:quantity_by_size]
    if quantity == %{} do
      0
    else
      Enum.reduce(quantity, 0, 
        fn {_, n}, acc -> n + acc 
      end)
    end 
  end
end
