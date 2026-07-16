class OrderItem < ApplicationRecord
  belongs_to :sub_order
  belongs_to :product

  validates :product_id, uniqueness: { scope: :sub_order_id }
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validates :unit_price_cents, numericality: { only_integer: true, greater_than: 0 }

  def subtotal_cents
    quantity * unit_price_cents
  end
end

# == Schema Information
#
# Table name: order_items
#
#  id               :integer          not null, primary key
#  quantity         :integer          not null
#  unit_price_cents :integer          not null
#  created_at       :datetime         not null
#  updated_at       :datetime         not null
#  product_id       :integer          not null
#  sub_order_id     :integer          not null
#
# Indexes
#
#  index_order_items_on_product_id                   (product_id)
#  index_order_items_on_sub_order_id                 (sub_order_id)
#  index_order_items_on_sub_order_id_and_product_id  (sub_order_id,product_id) UNIQUE
#
# Foreign Keys
#
#  product_id    (product_id => products.id)
#  sub_order_id  (sub_order_id => sub_orders.id)
#
