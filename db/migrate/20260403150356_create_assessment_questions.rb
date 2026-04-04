class CreateAssessmentQuestions < ActiveRecord::Migration[8.1]
  def change
    create_table :assessment_questions do |t|
      t.string :prompt
      t.string :dimension
      t.integer :position
      t.boolean :active

      t.timestamps
    end
  end
end
