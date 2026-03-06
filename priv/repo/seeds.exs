# Seeds for WestMarket
alias WestMarket.{Accounts, Market}

# Create admin user
{:ok, admin} = Accounts.create_user(%{
  email: "admin@westmarket.com",
  password_hash: Pbkdf2.hash_pwd_salt("admin123"),
  name: "Admin WestMarket",
  role: "admin",
  country: "Burkina Faso"
})

IO.puts("Created admin user: #{admin.email}")

# Create categories
categories = [
  %{name: "Fruits & Légumes", icon: "🥬", country: "Burkina Faso"},
  %{name: "Épicerie", icon: "🫘", country: "Burkina Faso"},
  %{name: "Artisanat", icon: "🧶", country: "Burkina Faso"},
  %{name: "Boissons", icon: "🧃", country: "Burkina Faso"},
  %{name: "Cosmétiques", icon: "🧴", country: "Burkina Faso"},
  %{name: "Tissus", icon: "👗", country: "Burkina Faso"},
]

Enum.each(categories, fn cat_attrs ->
  {:ok, _category} = Market.create_category(cat_attrs)
  IO.puts("Created category: #{cat_attrs.name}")
end)

# Create seller user and shop
{:ok, seller} = Accounts.create_user(%{
  email: "seller@westmarket.com",
  password_hash: Pbkdf2.hash_pwd_salt("seller123"),
  name: "Amidou Traoré",
  phone: "+22670123456",
  role: "seller",
  country: "Burkina Faso",
  city: "Ouagadougou"
})

{:ok, shop} = Market.create_shop(%{
  name: "Le Marché d'Amidou",
  description: "Meilleurs produits locaux du Burkina",
  phone: "+22670123456",
  whatsapp: "+22670123456",
  address: "Avenue Kwamé Nkrumah",
  city: "Ouagadougou",
  country: "Burkina Faso",
  is_verified: true,
  user_id: seller.id
})

IO.puts("Created shop: #{shop.name}")

# Create products
products = [
  %{name: "Tomates locales", price: 500, stock: 100, unit: "kg", is_featured: true, shop_id: shop.id},
  %{name: "Oignons rouges", price: 400, stock: 80, unit: "kg", is_featured: true, shop_id: shop.id},
  %{name: "Gombo séché", price: 1500, stock: 30, unit: "kg", is_featured: false, shop_id: shop.id},
  %{name: "Beurre de karité", price: 2500, stock: 20, unit: "pot", is_featured: true, shop_id: shop.id},
  %{name: "Miel pur", price: 3000, stock: 15, unit: "pot", is_featured: false, shop_id: shop.id},
  %{name: "Pagne wax", price: 8000, stock: 10, unit: "pièce", is_featured: true, shop_id: shop.id},
]

Enum.each(products, fn prod_attrs ->
  {:ok, _product} = Market.create_product(prod_attrs)
  IO.puts("Created product: #{prod_attrs.name}")
end)

IO.puts("\n✅ Database seeded successfully!")
IO.puts("Login credentials:")
IO.puts("  Admin: admin@westmarket.com / admin123")
IO.puts("  Seller: seller@westmarket.com / seller123")
