class CreateStocks < ActiveRecord::Migration[8.1]
  def change
    create_table :stocks do |t|
      t.references :store, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false, default: 0
      t.decimal :purchase_price, precision: 15, scale: 2
      t.decimal :selling_price, precision: 15, scale: 2

      t.timestamps
    end
    add_index :stocks, [:store_id, :product_id], unique: true
  end
end
