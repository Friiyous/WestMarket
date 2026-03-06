defmodule WestMarket.Repo.Migrations.CreateCategories do
  use Ecto.Migration

  def change do
    create table(:categories) do
      add :name, :string, null: false
      add :description, :text
      add :icon, :string
      add :country, :string # Pour filtrer par pays
      add :is_active, :boolean, default: true

      timestamps(type: :utc_datetime)
    end

    create index(:categories, [:name])
    create index(:categories, [:country])
  end
end
