defmodule WestMarketWeb.RegisterLive do
  use WestMarketWeb, :live_view

  alias WestMarket.Accounts

  def mount(_params, _session, socket) do
    socket = assign(socket, 
      name: "", 
      email: "", 
      phone: "", 
      password: "", 
      password_confirmation: "",
      country: "Burkina Faso",
      city: "",
      error: ""
    )
    {:ok, socket}
  end

  def handle_event("register", params, socket) do
    name = params["name"]
    email = params["email"]
    phone = params["phone"]
    password = params["password"]
    password_confirmation = params["password_confirmation"]
    country = params["country"]
    city = params["city"]

    if password != password_confirmation do
      {:noreply, assign(socket, error: "Les mots de passe ne correspondent pas")}
    else
      case Accounts.create_user(%{
        name: name,
        email: email,
        phone: phone,
        password_hash: password,
        country: country,
        city: city,
        role: "customer"
      }) do
        {:ok, _user} ->
          {:noreply, put_flash(socket, :info, "Compte créé avec succès ! Veuillez vous connecter.") |> redirect(to: "/login")}

        {:error, changeset} ->
          error_msg = changeset.errors |> hd() |> elem(1) |> then(fn {msg, _} -> msg end)
          {:noreply, assign(socket, error: error_msg)}
      end
    end
  end
end
