class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :name, null: false
      t.string :description
      t.string :slug, null: false

      t.timestamps

      t.index :slug, unique: true
    end
  end
end
