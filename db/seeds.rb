shop = Shop.find_or_initialize_by(name: "Almacén La Esquina")
shop.update!(api_key: ENV.fetch("SHOP_API_KEY", "development-shop-api-key"))

catalog = {
  "Casa Nativa" => [
    { name: "Taza Gres", price_cents: 1_299_000, stock: 48, image_name: "taza" },
    { name: "Florero Litoral", price_cents: 2_490_000, stock: 18, image_name: "florero" },
    { name: "Set Aperitivo", price_cents: 3_190_000, stock: 22, image_name: "aperitivo" }
  ],
  "Taller Bruma" => [
    { name: "Vela Cedro", price_cents: 990_000, stock: 64, image_name: "vela" },
    { name: "Manta Trama", price_cents: 4_890_000, stock: 15, image_name: "manta" },
    { name: "Cuaderno Oficio", price_cents: 1_590_000, stock: 36, image_name: "cuaderno" }
  ]
}

catalog.each do |maker_name, products|
  maker = Maker.find_or_create_by!(name: maker_name)

  products.each do |attributes|
    product = maker.products.find_or_initialize_by(name: attributes.fetch(:name))
    product.update!(attributes)
  end
end

puts "Datos listos para #{shop.name}: #{Maker.count} makers y #{Product.count} productos."
