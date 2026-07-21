class AddApiKeyToShops < ActiveRecord::Migration[8.1]
  def change
    add_column :shops, :api_key, :string
    add_index :shops, :api_key, unique: true
  end
end
