defmodule WestMarketWeb.PageController do
  use WestMarketWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
