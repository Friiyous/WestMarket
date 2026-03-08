defmodule WestMarketWeb.LoginLive do
  use WestMarketWeb, :live_view

  alias WestMarket.Accounts

  def mount(_params, _session, socket) do
    socket = assign(socket, email: "", password: "", error: "")
    {:ok, socket}
  end

  def handle_event("login", %{"email" => email, "password" => password}, socket) do
    case Accounts.authenticate_user(email, password) do
      {:ok, user} ->
        {:noreply, put_flash(socket, :info, "Bienvenue #{user.name || user.email} !") |> redirect(to: "/")}

      {:error, _reason} ->
        {:noreply, assign(socket, error: "Email ou mot de passe incorrect")}
    end
  end
end
