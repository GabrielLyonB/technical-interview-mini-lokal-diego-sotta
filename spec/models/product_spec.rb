require "rails_helper"

RSpec.describe Product do
  subject(:product) do
    described_class.new(
      maker: Maker.new(name: "Casa Nativa"),
      name: "Taza Gres",
      price_cents: price_cents,
      stock: stock,
      image_name: "taza"
    )
  end

  let(:price_cents) { 1_299_000 }
  let(:stock) { 12 }

  it "accepts positive integer prices and non-negative stock" do
    expect(product).to be_valid
  end

  it "rejects a zero price" do
    product.price_cents = 0

    expect(product).not_to be_valid
  end

  it "rejects negative stock" do
    product.stock = -1

    expect(product).not_to be_valid
  end
end
