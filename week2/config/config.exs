import Config

config :week2, Week2.Repo,
  database: "week2.db"

config :week2, ecto_repos: [Week2.Repo]
