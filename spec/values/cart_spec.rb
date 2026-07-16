require "rails_helper"

RSpec.describe Cart do
  let(:maker) { Maker.create!(name: "Casa Nativa") }
  let(:product) do
    maker.products.create!(
      name: "Taza Gres",
      price_cents: 1_299_000,
      stock: 10,
      image_name: "taza"
    )
  end

  it "adds quantities for the same product" do
    cart = described_class.new

    cart.add(product, 2)
    cart.add(product, 3)

    expect(cart.quantity_for(product)).to eq(5)
    expect(cart.total_cents).to eq(6_495_000)
  end

  it "rejects quantities that are not positive integers" do
    cart = described_class.new

    expect { cart.add(product, 0) }
      .to raise_error(Cart::InvalidQuantity, "La cantidad debe ser mayor que cero.")
  end

  it "ignores missing products from a persisted session" do
    cart = described_class.new("999999" => 2)

    expect(cart).to be_empty
  end
end
