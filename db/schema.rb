# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_07_16_122014) do
  create_table "makers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_makers_on_name", unique: true
  end

  create_table "order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "product_id", null: false
    t.integer "quantity", null: false
    t.integer "sub_order_id", null: false
    t.integer "unit_price_cents", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_order_items_on_product_id"
    t.index ["sub_order_id", "product_id"], name: "index_order_items_on_sub_order_id_and_product_id", unique: true
    t.index ["sub_order_id"], name: "index_order_items_on_sub_order_id"
    t.check_constraint "quantity > 0", name: "order_items_quantity_positive"
    t.check_constraint "unit_price_cents > 0", name: "order_items_unit_price_positive"
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "placed_at", null: false
    t.integer "shop_id", null: false
    t.string "status", default: "placed", null: false
    t.datetime "updated_at", null: false
    t.index ["shop_id"], name: "index_orders_on_shop_id"
  end

  create_table "products", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "image_name", null: false
    t.integer "maker_id", null: false
    t.string "name", null: false
    t.integer "price_cents", null: false
    t.integer "stock", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["maker_id", "name"], name: "index_products_on_maker_id_and_name", unique: true
    t.index ["maker_id"], name: "index_products_on_maker_id"
    t.check_constraint "price_cents > 0", name: "products_price_cents_positive"
    t.check_constraint "stock >= 0", name: "products_stock_non_negative"
  end

  create_table "shops", force: :cascade do |t|
    t.string "api_key"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["api_key"], name: "index_shops_on_api_key", unique: true
    t.index ["name"], name: "index_shops_on_name", unique: true
  end

  create_table "sub_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "maker_id", null: false
    t.integer "order_id", null: false
    t.datetime "updated_at", null: false
    t.index ["maker_id"], name: "index_sub_orders_on_maker_id"
    t.index ["order_id", "maker_id"], name: "index_sub_orders_on_order_id_and_maker_id", unique: true
    t.index ["order_id"], name: "index_sub_orders_on_order_id"
  end

  add_foreign_key "order_items", "products"
  add_foreign_key "order_items", "sub_orders"
  add_foreign_key "orders", "shops"
  add_foreign_key "products", "makers"
  add_foreign_key "sub_orders", "makers"
  add_foreign_key "sub_orders", "orders"
end
