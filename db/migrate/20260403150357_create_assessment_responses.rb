class CreateAssessmentResponses < ActiveRecord::Migration[8.1]
  def change
    create_table :assessment_responses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :assessment_question, null: false, foreign_key: true
      t.integer :score

      t.timestamps
    end
  end
end
