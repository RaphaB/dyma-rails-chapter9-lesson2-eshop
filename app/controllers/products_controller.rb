class ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]

  def index
    @products = Product.all
  end

  def show
    @product = Product.includes(reviews: :user).find(params[:id])
  end
end
