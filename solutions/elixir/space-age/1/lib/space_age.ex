defmodule SpaceAge do
  @earth_year_in_seconds 31557600 # Number of seconds in an earth year
  @mercury_period 0.2408467
  @venus_period 0.61519726
  @mars_period 1.8808158
  @jupiter_period 11.862615
  @saturn_period 29.447498
  @uranus_period 84.016846
  @neptune_period 164.79132
  
  @type planet ::
          :mercury
          | :venus
          | :earth
          | :mars
          | :jupiter
          | :saturn
          | :uranus
          | :neptune

  @doc """
  Return the number of years a person that has lived for 'seconds' seconds is
  aged on 'planet', or an error if 'planet' is not a planet.
  """
  @spec age_on(planet, pos_integer) :: {:ok, float} | {:error, String.t()}
  def age_on(:earth, seconds) do
    {:ok, seconds / @earth_year_in_seconds}
  end
  def age_on(:mercury, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @mercury_period}
  end
  def age_on(:venus, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @venus_period}
  end
  def age_on(:mars, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @mars_period}
  end
  def age_on(:jupiter, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @jupiter_period}
  end
  def age_on(:saturn, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @saturn_period}
  end
  def age_on(:uranus, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @uranus_period}
  end
  def age_on(:neptune, seconds) do
    {:ok, (seconds / @earth_year_in_seconds) / @neptune_period}
  end
  def age_on(planet, seconds) do
    {:error, "not a planet"}
  end
end
