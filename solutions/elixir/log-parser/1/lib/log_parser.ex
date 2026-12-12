defmodule LogParser do
  def valid_line?(line) do
    String.match?(line, ~r{^\[(DEBUG|INFO|WARNING|ERROR)\]})
  end

  def split_line(line) do
    Regex.split(~r{<[~=*\-]*>}, line)
  end

  def remove_artifacts(line) do
    String.replace(line, ~r{end-of-line[[:digit:]]+}i, "")
  end

  def tag_with_user_name(line) do
    match_user = ~r{User\s+([^\s]+)}
    if String.match?(line, match_user) do
      [_, user] = Regex.run(match_user, line)
      "[USER] #{user} #{line}"
      #String.replace(line, match_user, "[USER] !!!\\1!!! #{line}")
    else
      line
    end
  end
end
