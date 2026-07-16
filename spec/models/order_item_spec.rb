require "rails_helper"

RSpec.describe OrderItem do
  it "calculates its subtotal from the historical unit price" do
    item = described_class.new(quantity: 3, unit_price_cents: 1_250)

    expect(item.subtotal_cents).to eq(3_750)
  end
end
