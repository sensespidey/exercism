defmodule BirdCount do
  def today(list) when list == [] do
    nil
  end
  def today(list) do
    hd list
  end

  def increment_day_count(list) when list == [] do
    [1]
  end
  def increment_day_count(list) do
    [today | tail] = list
    [today + 1 | tail]
  end

  def has_day_without_birds?([]) do
    false
  end
  def has_day_without_birds?([0 | tail]) do
    true
  end
  def has_day_without_birds?([_ | tail]) do
    has_day_without_birds?(tail)
  end

  def total([]) do
    0
  end
  def total([head | tail]) do
    head + total(tail)
  end

  def busy_days([]) do
    0
  end
  def busy_days([head | tail]) when head > 4 do
    1 + busy_days(tail)
  end
  def busy_days([head | tail]) do
    busy_days(tail)
  end
end
