class AiProcessorJob < ApplicationJob
  queue_as :default

  def perform(journal_entry_id)
    journal_entry = JournalEntry.find(journal_entry_id)
    return if journal_entry.ai_processed_at.present?

    result = OpenRouterService.new.analyze_journal_entry(journal_entry)

    if result["summary"].present?
      journal_entry.user.ai_insights.create!(
        journal_entry: journal_entry,
        insight_type: "daily_reflection",
        summary: result["summary"],
        emotional_tone: result["emotional_tone"],
        recurring_pattern: result["recurring_pattern"],
        suggestion: result["suggestion"],
        next_prompt: result["next_prompt"],
        provider_name: "OpenRouter",
        ai_model_name: "google/gemini-2.0-flash-001",
        status: "completed"
      )
      journal_entry.update!(ai_processed_at: Time.current)
    end
  end
end
