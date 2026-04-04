class PromptTemplate < ApplicationRecord
  scope :active, -> { where(active: true) }

  validates :title, :prompt_text, presence: true
end
