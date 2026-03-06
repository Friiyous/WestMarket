defmodule WestMarket.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :email, :string, null: false
      add :password_hash, :string, null: false
      add :name, :string
      add :phone, :string
      add :role, :string, default: "customer" # customer, seller, admin
      add :country, :string
      add :city, :string
      add :is_active, :boolean, default: true

      timestamps(type: :utc_datetime)
    end

    create unique_index(:users, [:email])
  end
end
