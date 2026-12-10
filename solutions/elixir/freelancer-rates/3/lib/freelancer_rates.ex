defmodule FreelancerRates do
  def daily_rate(hourly_rate) do
    hourly_rate * 8.0
  end

  def apply_discount(before_discount, discount) do
    before_discount - (before_discount * discount / 100)
  end

  def monthly_rate(hourly_rate, discount) do
    before_discount = 22 * daily_rate(hourly_rate)
    trunc(Float.ceil(apply_discount(before_discount, discount)))
  end

  def days_in_budget(budget, hourly_rate, discount) do
    discount_percent = discount / 100
    inverse_discount = 1 / (1 - discount_percent)
    total_budget = budget * inverse_discount
    Float.floor(total_budget / daily_rate(hourly_rate), 1)
  end
end
