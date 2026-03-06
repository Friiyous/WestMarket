defmodule WestMarket.Repo.Migrations.CreateShops do
  use Ecto.Migration

  def change do
    create table(:shops) do
      add :name, :string, null: false
      add :description, :text
      add :logo, :string
      add :cover_image, :string
      add :phone, :string
      add :whatsapp, :string
      add :address, :string
      add :city, :string, null: false
      add :country, :string, null: false
      add :is_verified, :boolean, default: false
      add :is_active, :boolean, default: true
      add :user_id, references(:users, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:shops, [:user_id])
    create index(:shops, [:country])
    create index(:shops, [:city])
  end
end
