class CreateIdentityProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :identity_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :primary_type
      t.string :secondary_trait
      t.integer :direction_score
      t.integer :discipline_score
      t.integer :emotional_awareness_score
      t.integer :spiritual_alignment_score
      t.datetime :assessment_taken_at

      t.timestamps
    end
  end
end
