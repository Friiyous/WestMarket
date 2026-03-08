defmodule WestMarketWeb.DashboardLive do
  use WestMarketWeb, :live_view

  alias WestMarket.{Accounts, Market}

  def mount(_params, _session, socket) do
    # For demo, use the first seller
    seller = Accounts.get_user_by_email("seller@westmarket.com")
    
    if seller do
      shop = Market.get_shop_by_user(seller.id)
      products = if shop, do: Market.list_products_by_shop(shop.id), else: []
      orders = if shop, do: Market.list_orders_by_shop(shop.id), else: []
      
      # Analytics data
      stats = if shop, do: Market.get_orders_stats_by_shop(shop.id), else: nil
      weekly_orders = if shop, do: Market.get_orders_last_7_days(shop.id), else: []
      top_products = if shop, do: Market.get_top_products(shop.id), else: []
      
      {:ok, assign(socket, 
        user: seller, 
        shop: shop, 
        products: products,
        orders: orders,
        stats: stats,
        weekly_orders: weekly_orders,
        top_products: top_products,
        active_tab: "products"
      )}
    else
      {:ok, assign(socket, 
        user: nil, 
        shop: nil, 
        products: [], 
        orders: [], 
        stats: nil,
        weekly_orders: [],
        top_products: [],
        active_tab: "products"
      )}
    end
  end

  def handle_event("switch_tab", %{"tab" => tab}, socket) do
    {:noreply, assign(socket, active_tab: tab)}
  end
end
