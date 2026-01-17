class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.integer :rating
      t.text :comment

      t.belongs_to :user, null: false, foreign_key: true, index: true
      t.belongs_to :product, null: false, foreign_key: true, index: true

      t.timestamps

      t.index %i[user_id product_id], unique: true
    end
  end
end
