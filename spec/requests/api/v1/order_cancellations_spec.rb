require "rails_helper"

RSpec.describe "API order cancellations", type: :request do
  subject(:cancel_order) do
    post cancel_api_v1_order_path(order), headers: { "Authorization" => "Bearer #{shop.api_key}" }
  end

  let!(:shop) { Shop.create!(name: "Almacén La Esquina", api_key: "shop-api-key") }
  let!(:maker) { Maker.create!(name: "Casa Nativa") }
  let!(:product) do
    maker.products.create!(
      name: "Taza Gres",
      price_cents: 1_299_000,
      stock: 8,
      image_name: "taza"
    )
  end
  let!(:order) { shop.orders.create!(placed_at: Time.current) }
  let!(:sub_order) { order.sub_orders.create!(maker: maker) }

  before do
    sub_order.order_items.create!(product: product, quantity: 2, unit_price_cents: product.price_cents)
  end

  it "cancels the order" do
    cancel_order

    expect(response).to have_http_status(:ok)
    expect(response.parsed_body.dig("order", "status")).to eq("cancelled")
    expect(order.reload).to be_cancelled
  end

  it "restores the product stock" do
    expect { cancel_order }.to change { product.reload.stock }.from(8).to(10)
  end

  it "rejects a Bearer authorization without a token" do
    shop.update_column(:api_key, nil)

    post cancel_api_v1_order_path(order), headers: { "Authorization" => "Bearer" }

    expect(response).to have_http_status(:unauthorized)
    expect(response.parsed_body).to eq("error" => "API key inválida.")
    expect(order.reload).not_to be_cancelled
  end
end
