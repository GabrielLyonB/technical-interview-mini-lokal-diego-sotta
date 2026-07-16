class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :shop, null: false, foreign_key: true
      t.datetime :placed_at, null: false

      t.timestamps
    end
  end
end
