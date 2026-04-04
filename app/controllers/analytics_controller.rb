class AnalyticsController < ApplicationController
  def index
    @user = current_user
    @last_7_days = (6.days.ago.to_date..Date.current).to_a

    # Habit completion data
    @habit_data = @user.habits.where(active: true).map do |habit|
      {
        name: habit.name,
        data: @last_7_days.map { |date| @user.habit_logs.find_by(habit: habit, logged_on: date)&.completed ? 1 : 0 }
      }
    end

    # Weekly scores data
    @weekly_reviews = @user.weekly_reviews.order(week_start_date: :asc).last(5)
    @weekly_labels = @weekly_reviews.map { |r| r.week_start_date.strftime("%b %d") }
    @discipline_scores = @weekly_reviews.map(&:discipline_score)
    @clarity_scores = @weekly_reviews.map(&:clarity_score)
  end
end
