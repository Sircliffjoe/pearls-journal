class CreateMonthlyReflections < ActiveRecord::Migration[8.1]
  def change
    create_table :monthly_reflections do |t|
      t.references :user, null: false, foreign_key: true
      t.date :month_date
      t.text :starting_state
      t.text :current_state
      t.text :biggest_lesson
      t.text :next_month_change
      t.text :proud_of
      t.text :avoided
      t.text :mindset_shift

      t.timestamps
    end
  end
end
