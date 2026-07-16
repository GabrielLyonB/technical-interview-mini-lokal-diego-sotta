require "rails_helper"

RSpec.describe Order::CreateFromCartService do
  let(:shop) { Shop.create!(name: "Almacén La Esquina") }
  let(:first_maker) { Maker.create!(name: "Casa Nativa") }
  let(:second_maker) { Maker.create!(name: "Taller Bruma") }
  let(:first_product) do
    first_maker.products.create!(
      name: "Taza Gres",
      price_cents: 1_299_000,
      stock: 10,
      image_name: "taza"
    )
  end
  let(:second_product) do
    second_maker.products.create!(
      name: "Vela Cedro",
      price_cents: 990_000,
      stock: 10,
      image_name: "vela"
    )
  end

  it "creates one sub-order per maker and snapshots current prices" do
    cart = Cart.new
    cart.add(first_product, 2)
    cart.add(second_product, 3)

    order = described_class.new(shop: shop, cart: cart).create!

    expect(order.sub_orders.count).to eq(2)
    expect(order.order_items.count).to eq(2)
    expect(order.sub_orders.map(&:maker)).to contain_exactly(first_maker, second_maker)
    expect(order.total_cents).to eq(5_568_000)
    expect(first_product.reload.stock).to eq(8)
    expect(second_product.reload.stock).to eq(7)

    first_product.update!(price_cents: 2_000_000)

    expect(order.reload.total_cents).to eq(5_568_000)
  end

  it "does not create an order from an empty cart" do
    cart = Cart.new

    expect { described_class.new(shop: shop, cart: cart).create! }
      .to raise_error(Order::CreateFromCartService::EmptyCart)
    expect(Order.count).to eq(0)
  end

  it "does not create an order or deduct stock when a product has insufficient stock" do
    cart = Cart.new
    cart.add(first_product, 2)
    cart.add(second_product, 11)

    expect { described_class.new(shop: shop, cart: cart).create! }
      .to raise_error(
        Order::CreateFromCartService::InsufficientStock,
        "No hay stock suficiente de Vela Cedro. Hay 10 unidades disponibles."
      )

    expect(Order.count).to eq(0)
    expect(SubOrder.count).to eq(0)
    expect(OrderItem.count).to eq(0)
    expect(first_product.reload.stock).to eq(10)
    expect(second_product.reload.stock).to eq(10)
  end
end
