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

  def update_product(%Product{} = product, attrs) do
    product
    |> Product.changeset(attrs)
    |> Repo.update()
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

  # Analytics - Orders by status
  def get_orders_stats_by_shop(shop_id) do
    orders = list_orders_by_shop(shop_id)
    
    total = length(orders)
    pending = Enum.count(orders, fn o -> o.status == "pending" end)
    processing = Enum.count(orders, fn o -> o.status == "processing" end)
    shipped = Enum.count(orders, fn o -> o.status == "shipped" end)
    delivered = Enum.count(orders, fn o -> o.status == "delivered" end)
    cancelled = Enum.count(orders, fn o -> o.status == "cancelled" end)
    
    total_revenue = orders 
      |> Enum.filter(fn o -> o.status != "cancelled" end)
      |> Enum.reduce(Decimal.new(0), fn o, acc -> Decimal.add(acc, o.total_amount) end)
      |> Decimal.to_float()
    
    %{
      total: total,
      pending: pending,
      processing: processing,
      shipped: shipped,
      delivered: delivered,
      cancelled: cancelled,
      total_revenue: total_revenue
    }
  end

  # Analytics - Orders last 7 days
  def get_orders_last_7_days(shop_id) do
    seven_days_ago = DateTime.utc_now() |> DateTime.add(-7 * 24 * 3600, :second)
    
    Repo.all(from o in Order, 
      where: o.shop_id == ^shop_id and o.inserted_at >= ^seven_days_ago,
      order_by: [asc: o.inserted_at]
    )
    |> Enum.group_by(fn o -> DateTime.to_date(o.inserted_at) end)
    |> Enum.map(fn {date, orders} -> 
      {date, length(orders), orders |> Enum.reduce(Decimal.new(0), fn o, acc -> Decimal.add(acc, o.total_amount) end) |> Decimal.to_float()}
    end)
  end

  # Analytics - Top products
  def get_top_products(shop_id, limit \\ 5) do
    orders = list_orders_by_shop(shop_id) 
      |> Repo.preload(:order_items)
    
    product_sales = orders
      |> Enum.flat_map(fn o -> o.order_items end)
      |> Enum.group_by(fn i -> i.product_id end)
      |> Enum.map(fn {product_id, items} ->
        total_quantity = Enum.reduce(items, 0, fn i, acc -> acc + i.quantity end)
        total_revenue = items |> Enum.reduce(Decimal.new(0), fn i, acc -> Decimal.add(acc, i.price) end) |> Decimal.to_float()
        %{product_id: product_id, quantity: total_quantity, revenue: total_revenue}
      end)
      |> Enum.sort_by(& &1.quantity, :desc)
      |> Enum.take(limit)
    
    # Fetch product names
    Enum.map(product_sales, fn ps ->
      product = Repo.get(Product, ps.product_id)
      %{product: product, quantity: ps.quantity, revenue: ps.revenue}
    end)
  end
end
