module Products
  class ReviewsController < ApplicationController
    def new
      @product = Product.find(params[:product_id])
      @review = @product.reviews.build
    end

    def create
      @product = Product.find(params[:product_id])
      @review = Review.new

      @review.product = @product
      @review.user = User.all.sample
      @review.assign_attributes(review_params)

      if @review.save
        flash[:success] = "Votre avis a bien été enregistré."
        redirect_to product_path(@product)
      else
        flash.now[:error] = @review.errors.full_messages.to_sentence
        render :new, status: :unprocessable_entity
      end
    end

    private

    def review_params
      params.require(:review).permit(:rating, :comment)
    end
  end
end
