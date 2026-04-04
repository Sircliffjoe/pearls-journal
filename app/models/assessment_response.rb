class AssessmentResponse < ApplicationRecord
  belongs_to :user
  belongs_to :assessment_question
end
