class CreateMakers < ActiveRecord::Migration[8.1]
  def change
    create_table :makers do |t|
      t.string :name, null: false

      t.timestamps
    end

    add_index :makers, :name, unique: true
  end
end
