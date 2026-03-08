defmodule WestMarket.ProductImage do
  use Waffle.Definition

  @extensions ~w(.jpg .jpeg .png .gif)

  def validate(file) do
    file.extension in @extensions
  end

  def transform(:thumb, _) do
    {:convert, "-thumbnail 150x150^ -gravity center -extent 150x150"}
  end

  def transform(:large, _) do
    {:convert, "-resize 800x600>"}
  end

  def storage_dir(_version, {_file, scope}) do
    "uploads/products"
  end

  def filename(:thumb, {_file, scope}) do
    "#{scope.id}_thumb"
  end

  def filename(:large, {_file, scope}) do
    "#{scope.id}_large"
  end
end
