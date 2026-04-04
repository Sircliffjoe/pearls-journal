class WeeklyReviewsController < ApplicationController
  def index
    @weekly_reviews = current_user.weekly_reviews.order(week_start_date: :desc)
  end

  def show
    @weekly_review = current_user.weekly_reviews.find(params[:id])
  end

  def new
    @weekly_review = current_user.weekly_reviews.new(week_start_date: Date.current.beginning_of_week)
  end

  def create
    @weekly_review = current_user.weekly_reviews.new(weekly_review_params)

    if @weekly_review.save
      redirect_to weekly_reviews_path, notice: "Weekly review completed. Here's to another great week!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def weekly_review_params
    params.require(:weekly_review).permit(:week_start_date, :patterns_noticed, :repeated_challenges, :improvements, :needs_attention, :discipline_score, :clarity_score, :emotional_score, :spiritual_score, :next_week_focus)
  end
end
