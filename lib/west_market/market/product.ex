defmodule WestMarket.Market.Product do
  use Ecto.Schema
  import Ecto.Changeset

  schema "products" do
    field :name, :string
    field :description, :string
    field :price, :decimal
    field :original_price, :decimal
    field :currency, :string, default: "XOF"
    field :stock, :integer, default: 0
    field :images, :string # JSON array
    field :unit, :string, default: "pièce"
    field :is_featured, :boolean, default: false
    field :is_active, :boolean, default: true

    belongs_to :shop, WestMarket.Market.Shop
    belongs_to :category, WestMarket.Market.Category
    has_many :order_items, WestMarket.Market.OrderItem

    timestamps(type: :utc_datetime)
  end

  def changeset(product, attrs) do
    product
    |> cast(attrs, [:name, :description, :price, :original_price, :currency, :stock, :images, :unit, :is_featured, :is_active, :shop_id, :category_id])
    |> validate_required([:name, :price, :shop_id])
  end
end
