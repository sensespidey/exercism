defmodule BasketballWebsite do
  def extract_from_path(data, path) when path == "" do
    data
  end
  def extract_from_path(data, path) do
    [key | rest] = String.split(path, ".", parts: 2)
    extract_from_path(data[key], List.to_string(rest))
  end

  def get_in_path(data, path) do
    get_in(data, String.split(path, "."))
  end
end
