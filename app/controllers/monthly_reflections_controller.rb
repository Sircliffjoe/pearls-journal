class MonthlyReflectionsController < ApplicationController
  def index
    @monthly_reflections = current_user.monthly_reflections.order(month_date: :desc)
  end

  def show
    @monthly_reflection = current_user.monthly_reflections.find(params[:id])
  end

  def new
    @monthly_reflection = current_user.monthly_reflections.new(month_date: Date.current.beginning_of_month)
  end

  def create
    @monthly_reflection = current_user.monthly_reflections.new(monthly_reflection_params)

    if @monthly_reflection.save
      redirect_to monthly_reflections_path, notice: "Monthly reflection saved. Growth is a journey, not a destination."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def monthly_reflection_params
    params.require(:monthly_reflection).permit(:month_date, :starting_state, :current_state, :biggest_lesson, :next_month_change, :proud_of, :avoided, :mindset_shift)
  end
end
