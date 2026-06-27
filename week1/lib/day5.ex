# # Exercise 1 — Enum core

users = [
  %{name: "Fandi", role: :engineer, years: 8},
  %{name: "Budi", role: :admin, years: 5},
  %{name: "Sari", role: :engineer, years: 3},
  %{name: "Rina", role: :designer, years: 6}
]

# Enum.map(users, & &1.name)
# Enum.filter(users, & &1.years > 4)
# Enum.find(users, & &1.role == :engineer)
# Enum.count(users)
# Enum.sort(users, &(&1.years <= &2.years))

# # Exercise 2 — Enum.reduce

# years = Enum.map(users, & &1.years)
# Enum.reduce(years, 0, fn n, acc -> acc + n end)
# Enum.reduce(users, %{}, fn user, acc ->
#   Map.put(acc, user.name, user.role)
# end)

# # Exercise 3 — Enum.group_by

# group_roles = Enum.group_by(users, & &1.role)
# Enum.map(group_roles[:engineer], & &1.name)

defmodule Day5.MyList do
  def count([]), do: 0
  def count([_head | tail]), do: 1 + count(tail)

  def my_map([], _fun), do: []
  def my_map([head | tail], fun), do: [fun.(head) | my_map(tail, fun)]
end

defmodule Day5.Report do
  def generate(users) do
    total = Enum.count(users)

    by_role =
      Enum.group_by(users, & &1.role)
      |> Enum.map(fn {role, users} -> {role, Enum.count(users)} end)
      |> Enum.into(%{})

    avg_years = Enum.reduce(users, 0, fn user, acc -> acc + user.years end) / total
    names = Enum.map(users, & &1.name)

    %{
      total: total,
      by_role: by_role,
      avg_years: avg_years,
      names: names
    }
  end
end
