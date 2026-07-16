require "rails_helper"

RSpec.describe SubOrder do
  it "derives its subtotal from its items" do
    sub_order = described_class.new
    first_item = instance_double(OrderItem, subtotal_cents: 2_500)
    second_item = instance_double(OrderItem, subtotal_cents: 4_000)
    allow(sub_order).to receive(:order_items).and_return([ first_item, second_item ])

    expect(sub_order.subtotal_cents).to eq(6_500)
  end
end
