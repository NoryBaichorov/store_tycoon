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

ActiveRecord::Schema[8.1].define(version: 2026_12_20_105030) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "operation_items", force: :cascade do |t|
    t.bigint "operation_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity", null: false
    t.decimal "unit_price", precision: 15, scale: 2, null: false
    t.decimal "unit_cost", precision: 15, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["operation_id"], name: "index_operation_items_on_operation_id"
    t.index ["product_id"], name: "index_operation_items_on_product_id"
  end

  create_table "operations", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "operation_type", null: false
    t.decimal "total_amount", precision: 15, scale: 2, null: false
    t.text "note"
    t.datetime "occurred_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "occurred_at"], name: "index_operations_on_store_id_and_occurred_at"
    t.index ["store_id"], name: "index_operations_on_store_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stocks", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity", default: 0, null: false
    t.decimal "purchase_price", precision: 15, scale: 2
    t.decimal "selling_price", precision: 15, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_stocks_on_product_id"
    t.index ["store_id", "product_id"], name: "index_stocks_on_store_id_and_product_id", unique: true
    t.index ["store_id"], name: "index_stocks_on_store_id"
  end

  create_table "stores", force: :cascade do |t|
    t.string "name", null: false
    t.integer "stage", default: 0, null: false
    t.decimal "balance", precision: 15, scale: 2, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "operation_items", "operations"
  add_foreign_key "operation_items", "products"
  add_foreign_key "operations", "stores"
  add_foreign_key "stocks", "products"
  add_foreign_key "stocks", "stores"
end
