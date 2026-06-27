defmodule Week2.Repo.Migrations.CreateTasks do
  use Ecto.Migration

  def change do
    create table(:tasks) do
      add :title,  :string,  null: false
      add :done,   :boolean, default: false

      timestamps()
    end
  end
end
