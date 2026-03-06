defmodule WestMarketWeb.HomeLive do
  use WestMarketWeb, :live_view

  alias WestMarket.Market

  def mount(_params, _session, socket) do
    featured_products = Market.list_featured_products()
    categories = Market.list_categories()
    
    socket = assign(socket, 
      featured_products: featured_products,
      categories: categories,
      search_query: ""
    )
    
    {:ok, socket}
  end

  def handle_event("search", %{"query" => query}, socket) do
    {:noreply, assign(socket, search_query: query)}
  end
end
