class CreateJournalEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :journal_entries do |t|
      t.references :user, null: false, foreign_key: true
      t.date :entry_date
      t.text :morning_intention
      t.string :top_priority_1
      t.string :top_priority_2
      t.string :top_priority_3
      t.string :key_habit
      t.string :mindset
      t.text :evening_reflection
      t.text :wins
      t.text :shortcomings
      t.text :why_it_happened
      t.string :emotional_state
      t.references :prompt_template, null: false, foreign_key: true
      t.text :prompt_response
      t.string :completion_status
      t.datetime :ai_processed_at

      t.timestamps
    end
  end
end
