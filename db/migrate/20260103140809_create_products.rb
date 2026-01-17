class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.integer :price, null: false, default: 0
      t.string :description
      t.integer :stock_quantity, null: false, default: 0
      t.string :caracteristics, array: true, default: []

      t.belongs_to :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
