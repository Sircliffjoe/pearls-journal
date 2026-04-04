class DashboardController < ApplicationController
  def index
    @user = current_user
    @today_entry = @user.journal_entries.find_by(entry_date: Date.current)
    @habits = @user.habits.where(active: true)
    @habit_logs = @user.habit_logs.where(logged_on: Date.current).index_by(&:habit_id)
    @active_goals = @user.goals.where.not(status: "completed")
    @identity_profile = @user.identity_profile
    @latest_insight = @user.ai_insights.order(created_at: :desc).first
  end
end
