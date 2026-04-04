class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_one :identity_profile, dependent: :destroy
  has_many :assessment_responses, dependent: :destroy
  has_many :journal_entries, dependent: :destroy
  has_many :habits, dependent: :destroy
  has_many :habit_logs, dependent: :destroy
  has_many :goals, dependent: :destroy
  has_many :weekly_reviews, dependent: :destroy
  has_many :monthly_reflections, dependent: :destroy
  has_many :ai_insights, dependent: :destroy

  def onboarding_completed?
    onboarding_completed == true
  end

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, presence: true, uniqueness: true
  validates :password, presence: true, allow_nil: true
end
