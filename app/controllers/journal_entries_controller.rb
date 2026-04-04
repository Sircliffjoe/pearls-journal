class JournalEntriesController < ApplicationController
  before_action :set_journal_entry, only: [ :show, :edit, :update ]

  def index
    @journal_entries = current_user.journal_entries.order(entry_date: :desc)
  end

  def show
  end

  def new
    @journal_entry = current_user.journal_entries.new(entry_date: Date.current)
    @potential_prompts = PromptTemplate.active.where("applies_to_type = ? OR applies_to_type = 'All'", current_user.identity_profile&.primary_type)
    @journal_entry.prompt_template = @potential_prompts.sample
  end

  def create
    @journal_entry = current_user.journal_entries.new(journal_entry_params)
    @journal_entry.entry_date = Date.current

    if @journal_entry.save
      redirect_to dashboard_path, notice: "Morning intention set! Have a great day."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @journal_entry.update(journal_entry_params)
      if @journal_entry.evening_reflection.present? && @journal_entry.ai_processed_at.nil?
        # For now, we can run it synchronously or via a simple background job if ActiveJob is set up.
        # Let's assume we want immediate feedback for now or use the existing perform_later if it works.
        AiProcessorJob.perform_later(@journal_entry.id)
      end
      redirect_to @journal_entry, notice: "Reflection saved. Your AI insight will be ready shortly."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_journal_entry
    @journal_entry = current_user.journal_entries.find(params[:id])
  end

  def journal_entry_params
    params.require(:journal_entry).permit(:morning_intention, :top_priority_1, :top_priority_2, :top_priority_3, :key_habit, :mindset, :evening_reflection, :wins, :shortcomings, :why_it_happened, :emotional_state, :prompt_template_id, :prompt_response)
  end
end
