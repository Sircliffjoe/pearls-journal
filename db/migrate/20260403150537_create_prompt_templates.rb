class CreatePromptTemplates < ActiveRecord::Migration[8.1]
  def change
    create_table :prompt_templates do |t|
      t.string :title
      t.string :category
      t.text :prompt_text
      t.string :applies_to_type
      t.boolean :active
      t.boolean :spiritual_flag

      t.timestamps
    end
  end
end
