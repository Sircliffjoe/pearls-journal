class HabitsController < ApplicationController
  def index
    @habits = current_user.habits.where(active: true)
    @habit_logs = current_user.habit_logs.where(logged_on: Date.current).index_by(&:habit_id)
  end

  def new
    @habit = current_user.habits.new
  end

  def create
    @habit = current_user.habits.new(habit_params)
    @habit.active = true

    if @habit.save
      redirect_to habits_path, notice: "Habit created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def toggle
    @habit = current_user.habits.find(params[:id])
    @habit_log = current_user.habit_logs.find_or_initialize_by(habit: @habit, logged_on: Date.current)
    @habit_log.completed = !@habit_log.completed
    @habit_log.save!

    respond_to do |format|
      format.html { redirect_back fallback_location: dashboard_path }
      format.turbo_stream
    end
  end

  private

  def habit_params
    params.require(:habit).permit(:name, :category, :target_frequency)
  end
end
