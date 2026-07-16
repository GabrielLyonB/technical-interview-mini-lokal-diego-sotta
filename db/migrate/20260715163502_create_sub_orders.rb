class CreateSubOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :sub_orders do |t|
      t.references :order, null: false, foreign_key: true
      t.references :maker, null: false, foreign_key: true

      t.timestamps
    end

    add_index :sub_orders, [ :order_id, :maker_id ], unique: true
  end
end
