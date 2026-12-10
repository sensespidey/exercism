defmodule Username do
  @moduledoc """
  Module to sanitize usernames.
  """

  @doc """
  Sanitize usernames by removing all but lower case letters.
  """
  @spec sanitize(username :: charlist()) :: charlist()
  def sanitize([]) do
    []
  end
  def sanitize([c | tail]) do
    case c do
      c when c == ?_ -> [c] ++ sanitize(tail)
      c when c == ?ä -> ~c"ae" ++ sanitize(tail)
      c when c == ?ö -> ~c"oe" ++ sanitize(tail)
      c when c == ?ü -> ~c"ue" ++ sanitize(tail)
      c when c == ?ß -> ~c"ss" ++ sanitize(tail)
      c when c >= ?a and c <= ?z -> [c] ++ sanitize(tail)
      _ -> sanitize(tail)
    end
  end
end
