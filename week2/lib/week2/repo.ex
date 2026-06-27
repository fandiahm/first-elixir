defmodule Week2.Repo do
  use Ecto.Repo,
    otp_app: :week2,
    adapter: Ecto.Adapters.SQLite3
end
