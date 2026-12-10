defmodule RemoteControlCar do
  @enforce_keys [:nickname]
  defstruct [:nickname, battery_percentage: 100, distance_driven_in_meters: 0]

  def new(name \\ "none") do
    %RemoteControlCar{nickname: name}
  end

  def new(nickname) do
    %RemoteControlCar{nickname: nickname}
  end

  def display_distance(%RemoteControlCar{distance_driven_in_meters: distance} = _) do
    "#{distance} meters"
  end

  def display_battery(%RemoteControlCar{battery_percentage: battery} = _) do
    if battery == 0 do
      "Battery empty"
    else
      "Battery at #{battery}%"
    end
  end

  def drive(%RemoteControlCar{battery_percentage: battery} = remote_car) when battery == 0 do
    remote_car
  end
  def drive(%RemoteControlCar{battery_percentage: battery, distance_driven_in_meters: distance} = remote_car) do
    %{remote_car | battery_percentage: battery - 1, distance_driven_in_meters: distance + 20}
  end
end
