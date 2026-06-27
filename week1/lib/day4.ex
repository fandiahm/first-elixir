defmodule Day4.Greeter do
  # 1. def greet/1 — takes a name string, returns "Hello, <name>!"
  # 2. def greet/0 — no args, returns "Hello, stranger!"
  # 3. defp shout/1 — private, upcases a string (used internally)
  # 4. def loud_greet/1 — uses shout/1 internally, returns "HELLO, FANDI!"

  def greet(name) do
    "Hello, #{name}!"
  end

  def greet do
    "Hello, stranger!"
  end

  defp shout(string) do
    String.upcase(string)
  end

  def loud_greet(name) do
    shout("Hello, #{name}!")
  end
end

defmodule Day4.HttpStatus do
  # Handle these cases with multi-clause functions, no case/if:
  # status_text(200) -> "OK"
  # status_text(201) -> "Created"
  # status_text(404) -> "Not Found"
  # status_text(500) -> "Internal Server Error"
  # status_text(_)   -> "Unknown"

  def status_text(200), do: "OK"
  def status_text(201), do: "Created"
  def status_text(404), do: "Not Found"
  def status_text(500), do: "Internal Server Error"
  def status_text(_), do: "Unknown"
end

defmodule Day4.Access do
  # describe/1 takes a user map and returns a string:
  # %{role: :admin, name: name}    -> "<name> has full access"
  # %{role: :editor, name: name}   -> "<name> can edit content"
  # %{role: :viewer, name: name}   -> "<name> can view only"
  # anything else                  -> "Unknown user"

  def describe(%{role: :admin, name: name}), do: "#{name} has full access"
  def describe(%{role: :editor, name: name}), do: "#{name} can edit content"
  def describe(%{role: :viewer, name: name}), do: "#{name} can view only"
  def describe(_), do: "Unknown user"
end

defmodule Day4.TextProcessor do
  # process/1 takes a raw string and does ALL of these in one pipeline:
  # 1. trim whitespace
  # 2. downcase
  # 3. split into words
  # 4. filter out words shorter than 3 characters
  # 5. join back with " "
  #
  # process("  The cat sat on a mat  ")
  # => "the cat sat on mat"

  def process(string) do
    string
    |> String.trim()
    |> String.downcase()
    |> String.split()
    |> Enum.filter(fn word -> String.length(word) >= 3 end)
    |> Enum.join(" ")
  end
end

defmodule Day4.UserFormatter do
  # format/1 takes a user map and returns a formatted string.
  # Use multi-clause + a pipeline inside:
  #
  # %{name: "  fandi ahmad  ", role: :admin, years: 8}
  # => "FANDI AHMAD | Admin | 8 years"
  #
  # %{name: "  budi  ", role: :engineer, years: 3}
  # => "BUDI | Engineer | 3 years"
  #
  # Hints:
  # - String.trim, String.upcase, String.capitalize for name
  # - Atom.to_string + String.capitalize for role
  # - Integer.to_string for years

  def format(%{name: name, role: role, years: years}) do
    formatted_name =
      name
      |> String.trim()
      |> String.upcase()

    formatted_role =
      role
      |> Atom.to_string()
      |> String.capitalize()

    formatted_years = Integer.to_string(years) <> " years"

    "#{formatted_name} | #{formatted_role} | #{formatted_years}"
  end
end
