class AssessmentQuestion < ApplicationRecord
  has_many :assessment_responses, dependent: :destroy

  scope :active, -> { where(active: true) }

  validates :prompt, :dimension, presence: true
  validates :position, presence: true, uniqueness: true
end
