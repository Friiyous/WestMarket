defmodule WestMarket.Repo.Migrations.CreateOrders do
  use Ecto.Migration

  def change do
    create table(:orders) do
      add :order_number, :string, null: false
      add :status, :string, default: "pending" # pending, confirmed, preparing, shipped, delivered, cancelled
      add :total_amount, :decimal, precision: 15, scale: 2, null: false
      add :delivery_fee, :decimal, precision: 15, scale: 2, default: 0
      add :delivery_address, :string
      add :delivery_phone, :string
      add :delivery_notes, :text
      add :payment_method, :string, default: "cod" # cod (cash on delivery)
      add :payment_status, :string, default: "pending" # pending, paid, refunded
      add :customer_name, :string, null: false
      add :customer_phone, :string, null: false
      add :customer_country, :string
      add :customer_city, :string
      add :user_id, references(:users, on_delete: :nilify_all)
      add :shop_id, references(:shops, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create index(:orders, [:order_number], unique: true)
    create index(:orders, [:user_id])
    create index(:orders, [:shop_id])
    create index(:orders, [:status])
    create index(:orders, [:inserted_at])
  end
end
