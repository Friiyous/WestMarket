defmodule WestMarket.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :email, :string
    field :password_hash, :string
    field :name, :string
    field :phone, :string
    field :role, :string, default: "customer"
    field :country, :string
    field :city, :string
    field :is_active, :boolean, default: true

    # Relations
    has_many :shops, WestMarket.Market.Shop
    has_many :orders, WestMarket.Market.Order

    timestamps(type: :utc_datetime)
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:email, :password_hash, :name, :phone, :role, :country, :city, :is_active])
    |> validate_required([:email, :password_hash])
    |> validate_format(:email, ~r/@/)
    |> unique_constraint(:email)
    |> put_password_hash(attrs[:password_hash])
  end

  defp put_password_hash(changeset, nil), do: changeset
  defp put_password_hash(changeset, password) do
    hash = Pbkdf2.hash_pwd_salt(password)
    put_change(changeset, :password_hash, hash)
  end

  def roles, do: ["customer", "seller", "admin"]
end
