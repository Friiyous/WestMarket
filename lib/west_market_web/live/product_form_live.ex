defmodule WestMarketWeb.ProductFormLive do
  use WestMarketWeb, :live_view

  alias WestMarket.{Accounts, Market}
  alias WestMarket.ProductImage

  def mount(_params, _session, socket) do
    seller = Accounts.get_user_by_email("seller@westmarket.com")
    
    if seller do
      shop = Market.get_shop_by_user(seller.id)
      categories = Market.list_categories()
      
      socket = assign(socket, 
        shop: shop,
        categories: categories,
        name: "",
        description: "",
        price: "",
        stock: "",
        unit: "pièce",
        is_featured: false,
        success: "",
        error: ""
      )
      
      {:ok, socket}
    else
      {:ok, assign(socket, shop: nil)}
    end
  end

  def handle_event("save_product", params, socket) do
    if socket.assigns.shop do
      product_attrs = %{
        name: params["name"],
        description: params["description"],
        price: Decimal.new(params["price"]),
        stock: String.to_integer(params["stock"] || "0"),
        unit: params["unit"],
        is_featured: params["is_featured"] == "true",
        shop_id: socket.assigns.shop.id,
        is_active: true,
        currency: "XOF"
      }

      case Market.create_product(product_attrs) do
        {:ok, product} ->
          # Handle image upload if present
          if params["image"] && params["image"] != "" do
            # Store the uploaded file
            case ProductImage.store({params["image"], product}) do
              {:ok, _path} ->
                # Update product with image path
                Market.update_product(product, %{images: ["/uploads/products/#{product.id}_large.jpg"]})
              _ ->
                nil
            end
          end
          {:noreply, assign(socket, success: "Produit ajouté avec succès !", error: "")}
        
        {:error, _changeset} ->
          {:noreply, assign(socket, error: "Erreur lors de l'ajout du produit", success: "")}
      end
    else
      {:noreply, assign(socket, error: "Vous n'avez pas de boutique", success: "")}
    end
  end
end
