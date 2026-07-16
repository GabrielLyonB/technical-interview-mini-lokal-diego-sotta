class Product < ApplicationRecord
  belongs_to :maker

  has_many :order_items, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: { scope: :maker_id }
  validates :price_cents, numericality: { only_integer: true, greater_than: 0 }
  validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :image_name, presence: true
end

# == Schema Information
#
# Table name: products
#
#  id          :integer          not null, primary key
#  image_name  :string           not null
#  name        :string           not null
#  price_cents :integer          not null
#  stock       :integer          default(0), not null
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  maker_id    :integer          not null
#
# Indexes
#
#  index_products_on_maker_id           (maker_id)
#  index_products_on_maker_id_and_name  (maker_id,name) UNIQUE
#
# Foreign Keys
#
#  maker_id  (maker_id => makers.id)
#
