defmodule WestMarketWeb.CartLive do
  use WestMarketWeb, :live_view

  alias WestMarket.Market

  def mount(_params, _session, socket) do
    products = Market.list_products() |> Enum.take(3)
    
    cart_items = Enum.map(products, fn product ->
      %{
        id: product.id,
        product: product,
        quantity: 1
      }
    end)
    
    {:ok, assign(socket, 
      cart_items: cart_items,
      show_checkout: false,
      customer_name: "",
      customer_phone: "",
      delivery_address: "",
      payment_method: "cash",
      success: "",
      error: ""
    )}
  end

  def handle_event("update_quantity", %{"id" => id, "change" => change}, socket) do
    cart_items = Enum.map(socket.assigns.cart_items, fn item ->
      if item.id == String.to_integer(id) do
        new_qty = max(1, item.quantity + String.to_integer(change))
        %{item | quantity: new_qty}
      else
        item
      end
    end)
    
    {:noreply, assign(socket, cart_items: cart_items)}
  end

  def handle_event("remove_item", %{"id" => id}, socket) do
    cart_items = Enum.reject(socket.assigns.cart_items, fn item ->
      item.id == String.to_integer(id)
    end)
    
    {:noreply, assign(socket, cart_items: cart_items)}
  end

  def handle_event("toggle_checkout", _params, socket) do
    {:noreply, assign(socket, show_checkout: !socket.assigns.show_checkout)}
  end

  def handle_event("place_order", _params, socket) do
    if length(socket.assigns.cart_items) == 0 do
      {:noreply, assign(socket, error: "Votre panier est vide")}
    else
      {:noreply, assign(socket, 
        success: "Commande passée avec succès !",
        error: "",
        show_checkout: false,
        cart_items: []
      )}
    end
  end
end
