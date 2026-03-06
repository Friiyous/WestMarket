defmodule WestMarket.Market.OrderItem do
  use Ecto.Schema
  import Ecto.Changeset

  schema "order_items" do
    field :quantity, :integer, default: 1
    field :unit_price, :decimal
    field :subtotal, :decimal

    belongs_to :order, WestMarket.Market.Order
    belongs_to :product, WestMarket.Market.Product

    timestamps(type: :utc_datetime)
  end

  def changeset(order_item, attrs) do
    order_item
    |> cast(attrs, [:quantity, :unit_price, :subtotal, :order_id, :product_id])
    |> validate_required([:quantity, :unit_price, :subtotal, :order_id])
  end
end
