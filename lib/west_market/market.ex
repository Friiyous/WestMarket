defmodule WestMarket.Market do
  @moduledoc """
  The Market context - handles shops, products, orders
  """

  import Ecto.Query, warn: false
  alias WestMarket.Repo
  alias WestMarket.Market.{Category, Shop, Product, Order, OrderItem}

  # Categories
  def list_categories do
    Repo.all(Category)
  end

  def get_category!(id), do: Repo.get!(Category, id)

  def create_category(attrs \\ %{}) do
    %Category{}
    |> Category.changeset(attrs)
    |> Repo.insert()
  end

  # Shops
  def list_shops do
    Repo.all(Shop)
  end

  def list_shops_by_country(country) do
    Repo.all(from s in Shop, where: s.country == ^country and s.is_active == true)
  end

  def get_shop!(id), do: Repo.get!(Shop, id)

  def create_shop(attrs \\ %{}) do
    %Shop{}
    |> Shop.changeset(attrs)
    |> Repo.insert()
  end

  def get_shop_by_user(user_id) do
    Repo.get_by(Shop, user_id: user_id)
  end

  # Products
  def list_products do
    Repo.all(Product)
  end

  def list_featured_products do
    Repo.all(from p in Product, where: p.is_featured == true and p.is_active == true, preload: [:shop])
  end

  def list_products_by_shop(shop_id) do
    Repo.all(from p in Product, where: p.shop_id == ^shop_id and p.is_active == true)
  end

  def get_product!(id), do: Repo.get!(Product, id) |> Repo.preload(:shop)

  def create_product(attrs \\ %{}) do
    %Product{}
    |> Product.changeset(attrs)
    |> Repo.insert()
  end

  # Orders
  def list_orders do
    Repo.all(Order) |> Repo.preload([:order_items, :shop])
  end

  def list_orders_by_user(user_id) do
    Repo.all(from o in Order, where: o.user_id == ^user_id, order_by: [desc: o.inserted_at])
    |> Repo.preload([:order_items, :shop])
  end

  def list_orders_by_shop(shop_id) do
    Repo.all(from o in Order, where: o.shop_id == ^shop_id, order_by: [desc: o.inserted_at])
    |> Repo.preload([:order_items, :user])
  end

  def get_order!(id) do
    Repo.get!(Order, id) |> Repo.preload([:order_items, :shop, :user])
  end

  def create_order(attrs \\ %{}) do
    %Order{}
    |> Order.changeset(attrs)
    |> Repo.insert()
  end

  def update_order_status(%Order{} = order, status) do
    order
    |> Order.changeset(%{status: status})
    |> Repo.update()
  end

  def generate_order_number do
    timestamp = DateTime.utc_now() |> DateTime.to_unix()
    "WM-#{timestamp}"
  end

  def create_order_with_items(order_attrs, items_attrs) do
    Repo.transaction(fn ->
      order_number = generate_order_number()
      order = %{order_attrs | order_number: order_number}
      
      {:ok, order} = %Order{} |> Order.changeset(order) |> Repo.insert()
      
      items = Enum.map(items_attrs, fn item_attrs ->
        {:ok, item} = %OrderItem{} |> OrderItem.changeset(item_attrs) |> Repo.insert()
        item
      end)
      
      %{order | order_items: items}
    end)
  end
end
