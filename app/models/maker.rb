class Maker < ApplicationRecord
  has_many :products, dependent: :restrict_with_error
  has_many :sub_orders, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true
end

# == Schema Information
#
# Table name: makers
#
#  id         :integer          not null, primary key
#  name       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_makers_on_name  (name) UNIQUE
#
