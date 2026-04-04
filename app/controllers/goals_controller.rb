class GoalsController < ApplicationController
  def index
    @goals = current_user.goals.order(target_date: :asc)
  end

  def new
    @goal = current_user.goals.new
  end

  def create
    @goal = current_user.goals.new(goal_params)
    @goal.status = "active"
    @goal.progress_percentage = 0

    if @goal.save
      redirect_to goals_path, notice: "Goal set! You've got this."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def goal_params
    params.require(:goal).permit(:title, :category, :description, :why_this_matters, :target_date, :timeframe_type)
  end
end
