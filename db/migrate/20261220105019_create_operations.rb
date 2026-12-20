class CreateOperations < ActiveRecord::Migration[8.1]
  def change
    create_table :operations do |t|
      t.references :store, null: false, foreign_key: true
      t.string :operation_type, null: false
      t.decimal :total_amount, null: false, precision: 15, scale: 2
      t.text :note
      t.datetime :occurred_at, null: false

      t.timestamps
    end
    add_index :operations, [:store_id, :occurred_at]
  end
end
