defmodule WestMarket.Repo do
  use Ecto.Repo,
    otp_app: :west_market,
    adapter: Ecto.Adapters.SQLite3
end
