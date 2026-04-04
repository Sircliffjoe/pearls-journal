class AddProfileFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :full_name, :string
    add_column :users, :username, :string
    add_index :users, :username, unique: true
    add_column :users, :age_range, :string
    add_column :users, :country, :string
    add_column :users, :city, :string
    add_column :users, :faith_preference, :string
    add_column :users, :spirituality_preference, :string
    add_column :users, :timezone, :string
    add_column :users, :preferred_growth_focus, :string
    add_column :users, :onboarding_completed, :boolean
    add_column :users, :subscription_tier, :string
  end
end
