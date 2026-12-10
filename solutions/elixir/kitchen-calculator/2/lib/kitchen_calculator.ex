defmodule KitchenCalculator do
  def get_volume(volume_pair) do
    elem(volume_pair, 1)
  end

  def to_milliliter({:milliliter, _} = volume_pair) do
    volume_pair
  end
  def to_milliliter({:tablespoon, volume} = _) do
    {:milliliter, volume * 15}
  end
  def to_milliliter({:teaspoon, volume} = _) do
    {:milliliter, volume * 5}
  end
  def to_milliliter({:fluid_ounce, volume} = _) do
    {:milliliter, volume * 30}
  end
  def to_milliliter({:cup, volume} = _) do
    {:milliliter, volume * 240}
  end

  def from_milliliter(volume_pair, :milliliter = _) do
    volume_pair
  end
  def from_milliliter(volume_pair, :tablespoon = _) do
    {:tablespoon, get_volume(to_milliliter(volume_pair)) / 15 } 
  end
  def from_milliliter(volume_pair, :teaspoon = _) do
    {:teaspoon, get_volume(to_milliliter(volume_pair)) / 5 }
  end
  def from_milliliter(volume_pair, :fluid_ounce = _) do
    {:fluid_ounce, get_volume(to_milliliter(volume_pair)) / 30 }
  end
  def from_milliliter(volume_pair, :cup = _) do
    {:cup, get_volume(to_milliliter(volume_pair)) / 240}
  end

  def convert(volume_pair, unit) do
    from_milliliter(
      to_milliliter(volume_pair),
      unit
    )
  end
end
