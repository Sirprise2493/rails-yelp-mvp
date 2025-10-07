# app/controllers/reviews_controller.rb
class ReviewsController < ApplicationController
  before_action :set_restaurant

  def create
    @review = @restaurant.reviews.new(review_params)
    if @review.save
      redirect_to @restaurant, notice: 'Review hinzugefügt.'
    else
      # Bei Fehlern erneut die Restaurant-Show rendern (Form + Fehler anzeigen)
      render 'restaurants/show', status: :unprocessable_entity
    end
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def review_params
    params.require(:review).permit(:rating, :content)
  end
end
