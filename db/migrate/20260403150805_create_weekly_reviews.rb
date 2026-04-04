class CreateWeeklyReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :weekly_reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.date :week_start_date
      t.text :patterns_noticed
      t.text :repeated_challenges
      t.text :improvements
      t.text :needs_attention
      t.integer :discipline_score
      t.integer :clarity_score
      t.integer :emotional_score
      t.integer :spiritual_score
      t.text :next_week_focus

      t.timestamps
    end
  end
end
