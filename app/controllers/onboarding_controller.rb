class OnboardingController < ApplicationController
  # Ensure user is authenticated for onboarding
  # In Rails 8, authenticatable handles this, assuming 'require_authentication' or similar is needed if not public.
  # For now, let's assume we need to be logged in.
  before_action :require_authentication

  STEPS = %w[welcome profile identity_assessment reveal_type goals_habits].freeze

  def show
    @step = params[:step] || current_user.onboarding_step || "welcome"
    @questions = AssessmentQuestion.active.order(:position) if @step == "identity_assessment"
    @profile = current_user.identity_profile if @step == "reveal_type"
  end

  def update
    @step = params[:step]

    case @step
    when "profile"
      current_user.update(user_params)
      next_step = "identity_assessment"
    when "identity_assessment"
      save_assessment_responses
      IdentityCalculator.new(current_user).calculate!
      next_step = "reveal_type"
    when "reveal_type"
      next_step = "goals_habits"
    when "goals_habits"
      save_habits_and_goal
      current_user.update(onboarding_completed: true)
      redirect_to dashboard_path, notice: "Welcome to Pearls Journal! Your journey starts here." and return
    else
      next_step = STEPS[STEPS.index(@step).to_i + 1] || "welcome"
    end

    redirect_to onboarding_path(step: next_step)
  end

  private

  def user_params
    params.require(:user).permit(:full_name, :age_range, :country, :city, :faith_preference, :preferred_growth_focus)
  end

  def save_habits_and_goal
    if params[:habits].present?
      params[:habits].each do |habit_name|
        category = case habit_name
        when "Daily Journaling" then "Discipline"
        when "Morning Reflection" then "Focus"
        when "Evening Gratitude" then "Emotional"
        when "Spiritual Reading" then "Faith"
        when "Deep Focus (1hr)" then "Productivity"
        when "Movement / Exercise" then "Health"
        else "Growth"
        end
        current_user.habits.find_or_create_by!(name: habit_name, category: category, active: true)
      end
    end

    if params[:initial_goal].present?
      current_user.goals.create!(
        title: params[:initial_goal],
        category: "Growth",
        timeframe_type: "30_days",
        target_date: 30.days.from_now,
        status: "active"
      )
    end
  end

  def save_assessment_responses
    params[:responses].each do |question_id, score|
      current_user.assessment_responses.find_or_initialize_by(assessment_question_id: question_id).update!(score: score)
    end
  end
end
