require "rails_helper"

RSpec.describe Maker do
  it "does not allow deletion while it has products" do
    maker = described_class.create!(name: "Casa Nativa")
    maker.products.create!(name: "Taza", price_cents: 1_000, stock: 4, image_name: "taza")

    expect(maker.destroy).to be_falsey
    expect(described_class.exists?(maker.id)).to be(true)
  end
end
