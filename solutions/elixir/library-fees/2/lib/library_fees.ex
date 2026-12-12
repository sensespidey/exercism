defmodule LibraryFees do
  def datetime_from_string(string) do
    NaiveDateTime.from_iso8601!(string)  
  end

  def before_noon?(datetime) do
    time = NaiveDateTime.to_time(datetime)
    case Time.compare(time, ~T[12:00:00]) do
      :lt -> true
      :eq -> false
      :gt -> false
    end
  end

  def return_date(checkout_datetime) do
    if before_noon?(checkout_datetime) do
      checkout_datetime
      |> NaiveDateTime.to_date
      |> Date.shift(day: 28)
    else
      checkout_datetime
      |> NaiveDateTime.to_date
      |> Date.shift(day: 29)
    end
  end

  def days_late(planned_return_date, actual_return_datetime) do
    actual = NaiveDateTime.to_date(actual_return_datetime)
    IO.inspect(planned_return_date, label: "planned")
    IO.inspect(actual, label: "actual")

    case Date.compare(planned_return_date, actual) do
      :gt -> 0
      :eq -> 0
      :lt -> Date.diff(actual, planned_return_date)
    end
   end

  def monday?(datetime) do
    d = NaiveDateTime.to_date(datetime)
    case Date.day_of_week(d) do
      1 -> true
      _ -> false
    end
  end

  def calculate_late_fee(checkout, return, rate) do
    c = datetime_from_string(checkout)
    r = datetime_from_string(return)
    due = return_date(c)
    fee = days_late(due, r) * rate
    if monday?(r) do
      trunc(fee * 0.5)
    else
      fee
    end
  end
end
