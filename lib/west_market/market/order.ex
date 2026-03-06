defmodule WestMarket.Market.Order do
  use Ecto.Schema
  import Ecto.Changeset

  schema "orders" do
    field :order_number, :string
    field :status, :string, default: "pending"
    field :total_amount, :decimal
    field :delivery_fee, :decimal, default: 0
    field :delivery_address, :string
    field :delivery_phone, :string
    field :delivery_notes, :string
    field :payment_method, :string, default: "cod"
    field :payment_status, :string, default: "pending"
    field :customer_name, :string
    field :customer_phone, :string
    field :customer_country, :string
    field :customer_city, :string

    belongs_to :user, WestMarket.Accounts.User
    belongs_to :shop, WestMarket.Market.Shop
    has_many :order_items, WestMarket.Market.OrderItem

    timestamps(type: :utc_datetime)
  end

  def statuses, do: ["pending", "confirmed", "preparing", "shipped", "delivered", "cancelled"]

  def changeset(order, attrs) do
    order
    |> cast(attrs, [:order_number, :status, :total_amount, :delivery_fee, :delivery_address, :delivery_phone, :delivery_notes, :payment_method, :payment_status, :customer_name, :customer_phone, :customer_country, :customer_city, :user_id, :shop_id])
    |> validate_required([:order_number, :customer_name, :customer_phone, :total_amount])
  end
end
