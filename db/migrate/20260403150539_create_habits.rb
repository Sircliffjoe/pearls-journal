class CreateHabits < ActiveRecord::Migration[8.1]
  def change
    create_table :habits do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :category
      t.string :target_frequency
      t.boolean :active
      t.datetime :archived_at

      t.timestamps
    end
  end
end
