class Shop < ApplicationRecord
  has_many :orders, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true

  before_save :regenerate_api_key

  private

  def regenerate_api_key
    self.api_key = SecureRandom.hex(32) if self.api_key.blank?
  end
end

# == Schema Information
#
# Table name: shops
#
#  id         :integer          not null, primary key
#  api_key    :string
#  name       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_shops_on_api_key  (api_key) UNIQUE
#  index_shops_on_name     (name) UNIQUE
#
