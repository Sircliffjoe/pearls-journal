# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_03_150807) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "ai_insights", force: :cascade do |t|
    t.string "ai_model_name"
    t.datetime "created_at", null: false
    t.string "emotional_tone"
    t.string "insight_type"
    t.bigint "journal_entry_id", null: false
    t.text "next_prompt"
    t.string "provider_name"
    t.string "recurring_pattern"
    t.string "status"
    t.text "suggestion"
    t.text "summary"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["journal_entry_id"], name: "index_ai_insights_on_journal_entry_id"
    t.index ["user_id"], name: "index_ai_insights_on_user_id"
  end

  create_table "assessment_questions", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.string "dimension"
    t.integer "position"
    t.string "prompt"
    t.datetime "updated_at", null: false
  end

  create_table "assessment_responses", force: :cascade do |t|
    t.bigint "assessment_question_id", null: false
    t.datetime "created_at", null: false
    t.integer "score"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["assessment_question_id"], name: "index_assessment_responses_on_assessment_question_id"
    t.index ["user_id"], name: "index_assessment_responses_on_user_id"
  end

  create_table "goals", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "progress_percentage"
    t.string "status"
    t.date "target_date"
    t.string "timeframe_type"
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.text "why_this_matters"
    t.index ["user_id"], name: "index_goals_on_user_id"
  end

  create_table "habit_logs", force: :cascade do |t|
    t.boolean "completed"
    t.datetime "created_at", null: false
    t.bigint "habit_id", null: false
    t.date "logged_on"
    t.text "notes"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["habit_id"], name: "index_habit_logs_on_habit_id"
    t.index ["user_id"], name: "index_habit_logs_on_user_id"
  end

  create_table "habits", force: :cascade do |t|
    t.boolean "active"
    t.datetime "archived_at"
    t.string "category"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "target_frequency"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_habits_on_user_id"
  end

  create_table "identity_profiles", force: :cascade do |t|
    t.datetime "assessment_taken_at"
    t.datetime "created_at", null: false
    t.integer "direction_score"
    t.integer "discipline_score"
    t.integer "emotional_awareness_score"
    t.string "primary_type"
    t.string "secondary_trait"
    t.integer "spiritual_alignment_score"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_identity_profiles_on_user_id"
  end

  create_table "journal_entries", force: :cascade do |t|
    t.datetime "ai_processed_at"
    t.string "completion_status"
    t.datetime "created_at", null: false
    t.string "emotional_state"
    t.date "entry_date"
    t.text "evening_reflection"
    t.string "key_habit"
    t.string "mindset"
    t.text "morning_intention"
    t.text "prompt_response"
    t.bigint "prompt_template_id", null: false
    t.text "shortcomings"
    t.string "top_priority_1"
    t.string "top_priority_2"
    t.string "top_priority_3"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.text "why_it_happened"
    t.text "wins"
    t.index ["prompt_template_id"], name: "index_journal_entries_on_prompt_template_id"
    t.index ["user_id"], name: "index_journal_entries_on_user_id"
  end

  create_table "monthly_reflections", force: :cascade do |t|
    t.text "avoided"
    t.text "biggest_lesson"
    t.datetime "created_at", null: false
    t.text "current_state"
    t.text "mindset_shift"
    t.date "month_date"
    t.text "next_month_change"
    t.text "proud_of"
    t.text "starting_state"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_monthly_reflections_on_user_id"
  end

  create_table "prompt_templates", force: :cascade do |t|
    t.boolean "active"
    t.string "applies_to_type"
    t.string "category"
    t.datetime "created_at", null: false
    t.text "prompt_text"
    t.boolean "spiritual_flag"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "age_range"
    t.string "city"
    t.string "country"
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "faith_preference"
    t.string "full_name"
    t.boolean "onboarding_completed"
    t.string "onboarding_step"
    t.string "password_digest", null: false
    t.string "preferred_growth_focus"
    t.string "spirituality_preference"
    t.string "subscription_tier"
    t.string "timezone"
    t.datetime "updated_at", null: false
    t.string "username"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "weekly_reviews", force: :cascade do |t|
    t.integer "clarity_score"
    t.datetime "created_at", null: false
    t.integer "discipline_score"
    t.integer "emotional_score"
    t.text "improvements"
    t.text "needs_attention"
    t.text "next_week_focus"
    t.text "patterns_noticed"
    t.text "repeated_challenges"
    t.integer "spiritual_score"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.date "week_start_date"
    t.index ["user_id"], name: "index_weekly_reviews_on_user_id"
  end

  add_foreign_key "ai_insights", "journal_entries"
  add_foreign_key "ai_insights", "users"
  add_foreign_key "assessment_responses", "assessment_questions"
  add_foreign_key "assessment_responses", "users"
  add_foreign_key "goals", "users"
  add_foreign_key "habit_logs", "habits"
  add_foreign_key "habit_logs", "users"
  add_foreign_key "habits", "users"
  add_foreign_key "identity_profiles", "users"
  add_foreign_key "journal_entries", "prompt_templates"
  add_foreign_key "journal_entries", "users"
  add_foreign_key "monthly_reflections", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "weekly_reviews", "users"
end
