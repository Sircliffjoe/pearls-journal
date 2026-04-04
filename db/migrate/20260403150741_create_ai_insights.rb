class CreateAiInsights < ActiveRecord::Migration[8.1]
  def change
    create_table :ai_insights do |t|
      t.references :user, null: false, foreign_key: true
      t.references :journal_entry, null: false, foreign_key: true
      t.string :insight_type
      t.text :summary
      t.string :emotional_tone
      t.string :recurring_pattern
      t.text :suggestion
      t.text :next_prompt
      t.string :provider_name
      t.string :ai_model_name
      t.string :status

      t.timestamps
    end
  end
end
