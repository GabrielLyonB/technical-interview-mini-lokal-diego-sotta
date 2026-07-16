class SubOrder < ApplicationRecord
  belongs_to :order
  belongs_to :maker

  has_many :order_items, dependent: :destroy

  validates :maker_id, uniqueness: { scope: :order_id }

  def subtotal_cents
    order_items.sum(&:subtotal_cents)
  end
end

# == Schema Information
#
# Table name: sub_orders
#
#  id         :integer          not null, primary key
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  maker_id   :integer          not null
#  order_id   :integer          not null
#
# Indexes
#
#  index_sub_orders_on_maker_id               (maker_id)
#  index_sub_orders_on_order_id               (order_id)
#  index_sub_orders_on_order_id_and_maker_id  (order_id,maker_id) UNIQUE
#
# Foreign Keys
#
#  maker_id  (maker_id => makers.id)
#  order_id  (order_id => orders.id)
#
