class Category < ApplicationRecord
  has_many :products

  validates :name, :slug, presence: true
end
