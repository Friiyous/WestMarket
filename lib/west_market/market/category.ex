defmodule WestMarket.Market.Category do
  use Ecto.Schema
  import Ecto.Changeset

  schema "categories" do
    field :name, :string
    field :description, :string
    field :icon, :string
    field :country, :string
    field :is_active, :boolean, default: true

    has_many :products, WestMarket.Market.Product

    timestamps(type: :utc_datetime)
  end

  def changeset(category, attrs) do
    category
    |> cast(attrs, [:name, :description, :icon, :country, :is_active])
    |> validate_required([:name])
  end
end
