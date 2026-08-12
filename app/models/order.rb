class Order < ApplicationRecord
  belongs_to :shop

  has_many :sub_orders, dependent: :destroy
  has_many :order_items, through: :sub_orders

  enum :status, { placed: "placed", cancelled: "cancelled" }, default: :placed

  validates :placed_at, presence: true

  def total_cents
    sub_orders.sum(&:subtotal_cents)
  end
end

# == Schema Information
#
# Table name: orders
#
#  id         :integer          not null, primary key
#  placed_at  :datetime         not null
#  status     :string           default("placed"), not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  shop_id    :integer          not null
#
# Indexes
#
#  index_orders_on_shop_id  (shop_id)
#
# Foreign Keys
#
#  shop_id  (shop_id => shops.id)
#
