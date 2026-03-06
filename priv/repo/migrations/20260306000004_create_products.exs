defmodule WestMarket.Repo.Migrations.CreateProducts do
  use Ecto.Migration

  def change do
    create table(:products) do
      add :name, :string, null: false
      add :description, :text
      add :price, :decimal, precision: 15, scale: 2, null: false
      add :original_price, :decimal, precision: 15, scale: 2
      add :currency, :string, default: "XOF"
      add :stock, :integer, default: 0
      add :images, :text # JSON array of image URLs
      add :unit, :string, default: "pièce" # pièce, kg, litre, etc.
      add :is_featured, :boolean, default: false
      add :is_active, :boolean, default: true
      add :shop_id, references(:shops, on_delete: :delete_all), null: false
      add :category_id, references(:categories, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create index(:products, [:shop_id])
    create index(:products, [:category_id])
    create index(:products, [:is_featured])
    create index(:products, [:is_active])
  end
end
