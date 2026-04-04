class OpenRouterService
  API_URL = "https://openrouter.ai/api/v1/chat/completions"

  def initialize(api_key = ENV["OPENROUTER_API_KEY"])
    @api_key = api_key
  end

  def analyze_journal_entry(journal_entry)
    user = journal_entry.user
    profile = user.identity_profile

    prompt = <<~PROMPT
      You are an expert growth coach for Pearls Journal, a platform for personal development.
      Analyze the following journal entry for a user with the identity type: #{profile&.primary_type || 'Unknown'}.

      User Profile context: #{profile&.primary_type} - #{profile&.secondary_trait}.

      Journal Entry for #{journal_entry.entry_date}:
      Morning Intention: #{journal_entry.morning_intention}
      Top Priorities: #{[ journal_entry.top_priority_1, journal_entry.top_priority_2, journal_entry.top_priority_3 ].compact_blank.join(', ')}
      Mindset: #{journal_entry.mindset}

      Evening Reflection: #{journal_entry.evening_reflection}
      Wins: #{journal_entry.wins}
      Shortcomings: #{journal_entry.shortcomings}
      Why it happened: #{journal_entry.why_it_happened}
      Mood: #{journal_entry.emotional_state}
      Response to Prompt: #{journal_entry.prompt_response}

      Please provide a response in JSON format with the following keys:
      - summary: A 2-sentence thoughtful summary of their day.
      - emotional_tone: A brief description of their emotional state.
      - recurring_pattern: Any pattern you notice (e.g. procrastination, high energy, resilience).
      - suggestion: One practical, grounded next step for tomorrow.
      - next_prompt: A deep reflection prompt for their next journal entry.

      The tone must be thoughtful, encouraging, grounded, and practical. Do not be overly preachy.
    PROMPT

    response = faraday_client.post do |req|
      req.body = {
        model: "google/gemini-2.0-flash-001", # High quality, fast model
        messages: [ { role: "user", content: prompt } ],
        response_format: { type: "json_object" }
      }.to_json
    end

    JSON.parse(response.body)
  rescue StandardError => e
    Rails.logger.error "OpenRouter API Error: #{e.message}"
    { error: e.message }
  end

  private

  def faraday_client
    Faraday.new(url: API_URL) do |f|
      f.headers["Authorization"] = "Bearer #{@api_key}"
      f.headers["Content-Type"] = "application/json"
      f.adapter Faraday.default_adapter
    end
  end
end
