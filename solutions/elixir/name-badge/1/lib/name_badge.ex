defmodule NameBadge do
  def print(id, name, department) when is_nil(department) do
    print(id, name, "OWNER")
  end
  def print(id, name, department) do
    d = String.upcase(department)
    if is_nil(id) do
      "#{name} - #{d}"
    else
      "[#{id}] - #{name} - #{d}"  
    end
  end
end
