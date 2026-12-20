class CreateStores < ActiveRecord::Migration[8.1]
  def change
    create_table :stores do |t|
      t.string :name, null: false
      t.integer :stage, null: false, default: 0
      t.decimal :balance, null: false, default: 0.0, precision: 15, scale: 2

      t.timestamps
    end
  end
end
