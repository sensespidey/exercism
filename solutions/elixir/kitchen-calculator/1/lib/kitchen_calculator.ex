defmodule KitchenCalculator do
  def get_volume(volume_pair) do
    elem(volume_pair, 1)
  end

  def to_milliliter({:milliliter, volume} = volume_pair) do
    volume_pair
  end
  def to_milliliter({:tablespoon, volume} = volume_pair) do
    {:milliliter, volume * 15}
  end
  def to_milliliter({:teaspoon, volume} = volume_pair) do
    {:milliliter, volume * 5}
  end
  def to_milliliter({:fluid_ounce, volume} = volume_pair) do
    {:milliliter, volume * 30}
  end
  def to_milliliter({:cup, volume} = volume_pair) do
    {:milliliter, volume * 240}
  end

  def from_milliliter(volume_pair, :milliliter = unit) do
    volume_pair
  end
  def from_milliliter(volume_pair, :tablespoon = unit) do
    {unit, get_volume(to_milliliter(volume_pair)) / 15 } 
  end
  def from_milliliter(volume_pair, :teaspoon = unit) do
    {unit, get_volume(to_milliliter(volume_pair)) / 5 }
  end
  def from_milliliter(volume_pair, :fluid_ounce = unit) do
    {unit, get_volume(to_milliliter(volume_pair)) / 30 }
  end
  def from_milliliter(volume_pair, :cup = unit) do
    {unit, get_volume(to_milliliter(volume_pair)) / 240}
  end

  def convert(volume_pair, unit) do
    from_milliliter(
      to_milliliter(volume_pair),
      unit
    )
  end
end
