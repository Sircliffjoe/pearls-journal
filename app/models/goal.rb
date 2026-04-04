class Goal < ApplicationRecord
  belongs_to :user

  validates :title, :category, :target_date, presence: true
end
