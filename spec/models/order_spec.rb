require "rails_helper"

RSpec.describe Order do
  it "derives its total from its sub-orders" do
    order = described_class.new
    first_sub_order = instance_double(SubOrder, subtotal_cents: 2_500)
    second_sub_order = instance_double(SubOrder, subtotal_cents: 4_000)
    allow(order).to receive(:sub_orders).and_return([ first_sub_order, second_sub_order ])

    expect(order.total_cents).to eq(6_500)
  end
end
