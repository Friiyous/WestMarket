defmodule WestMarketWeb.ProductLive do
  use WestMarketWeb, :live_view

  alias WestMarket.Market

  def mount(%{"id" => product_id}, _session, socket) do
    case Market.get_product!(product_id) do
      nil ->
        {:ok, assign(socket, product: nil)}
      product ->
        {:ok, assign(socket, product: product, quantity: 1)}
    end
  end

  def handle_event("add_to_cart", %{"quantity" => _quantity}, socket) do
    # TODO: Implement cart functionality
    product = socket.assigns.product
    {:noreply, put_flash(socket, :info, "#{product.name} ajouté au panier !")}
  end
end
