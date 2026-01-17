class Review < ApplicationRecord
  belongs_to :product
  belongs_to :user

  validates :rating, presence: true, numericality: {in: 1..5}
  validates :product, uniqueness: { scope: :user }
end
