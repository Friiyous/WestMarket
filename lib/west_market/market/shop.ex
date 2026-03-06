defmodule WestMarket.Market.Shop do
  use Ecto.Schema
  import Ecto.Changeset

  schema "shops" do
    field :name, :string
    field :description, :string
    field :logo, :string
    field :cover_image, :string
    field :phone, :string
    field :whatsapp, :string
    field :address, :string
    field :city, :string
    field :country, :string
    field :is_verified, :boolean, default: false
    field :is_active, :boolean, default: true

    belongs_to :user, WestMarket.Accounts.User
    has_many :products, WestMarket.Market.Product
    has_many :orders, WestMarket.Market.Order

    timestamps(type: :utc_datetime)
  end

  def changeset(shop, attrs) do
    shop
    |> cast(attrs, [:name, :description, :logo, :cover_image, :phone, :whatsapp, :address, :city, :country, :is_verified, :is_active, :user_id])
    |> validate_required([:name, :city, :country, :user_id])
  end
end
