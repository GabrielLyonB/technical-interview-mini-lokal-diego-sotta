require "rails_helper"

RSpec.describe "Marketplace flow", type: :request do
  let!(:shop) { Shop.create!(name: "Almacén La Esquina") }
  let!(:first_maker) { Maker.create!(name: "Casa Nativa") }
  let!(:second_maker) { Maker.create!(name: "Taller Bruma") }
  let!(:first_product) do
    first_maker.products.create!(
      name: "Taza Gres",
      price_cents: 1_299_000,
      stock: 10,
      image_name: "taza"
    )
  end
  let!(:second_product) do
    second_maker.products.create!(
      name: "Vela Cedro",
      price_cents: 990_000,
      stock: 10,
      image_name: "vela"
    )
  end

  it "shows the product catalog" do
    get root_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Taza Gres", "Vela Cedro", "Almacén La Esquina")
  end

  it "adds products to the cart and creates grouped sub-orders" do
    post cart_items_path, params: { product_id: first_product.id, quantity: 2 }
    post cart_items_path, params: { product_id: second_product.id, quantity: 3 }

    expect do
      post orders_path
    end.to change(Order, :count).by(1)
      .and change(SubOrder, :count).by(2)
      .and change(OrderItem, :count).by(2)

    order = Order.last

    expect(response).to redirect_to(order_path(order))
    expect(order.total_cents).to eq(5_568_000)
    expect(first_product.reload.stock).to eq(8)
    expect(second_product.reload.stock).to eq(7)

    follow_redirect!

    expect(response.body).to include("Orden creada", "Casa Nativa", "Taller Bruma", "$55.680")
  end

  it "updates and removes an item from the cart" do
    post cart_items_path, params: { product_id: first_product.id, quantity: 1 }
    patch cart_item_path(first_product), params: { quantity: 4 }

    get cart_path

    expect(response.body).to include("value=\"4\"")

    delete cart_item_path(first_product)
    follow_redirect!

    expect(response.body).to include("Tu carrito está vacío")
  end

  it "explains invalid quantities" do
    post cart_items_path, params: { product_id: first_product.id, quantity: 0 }
    follow_redirect!

    expect(response.body).to include("La cantidad debe ser mayor que cero.")
  end

  it "keeps the cart when a product has insufficient stock" do
    post cart_items_path, params: { product_id: first_product.id, quantity: 11 }

    expect { post orders_path }.not_to change(Order, :count)
    expect(response).to redirect_to(cart_path)
    expect(first_product.reload.stock).to eq(10)

    follow_redirect!

    expect(response.body).to include(
      "No hay stock suficiente de Taza Gres. Hay 10 unidades disponibles.",
      "value=\"11\""
    )
  end
end
