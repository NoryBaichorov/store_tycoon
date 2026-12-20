class CreateOperationItems < ActiveRecord::Migration[8.1]
  def change
    create_table :operation_items do |t|
      t.references :operation, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false
      t.decimal :unit_price, null: false, precision: 15, scale: 2
      t.decimal :unit_cost, null: false, precision: 15, scale: 2

      t.timestamps
    end
  end
end
