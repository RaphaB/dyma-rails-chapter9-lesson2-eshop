class Product < ApplicationRecord
  belongs_to :category

  has_many :reviews

  validates :name, presence: true
  validates :price, :stock_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
