class CreateGoals < ActiveRecord::Migration[8.1]
  def change
    create_table :goals do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.string :category
      t.text :description
      t.text :why_this_matters
      t.date :target_date
      t.string :status
      t.string :timeframe_type
      t.integer :progress_percentage

      t.timestamps
    end
  end
end
