class IdentityCalculator
  def initialize(user)
    @user = user
    @responses = user.assessment_responses.includes(:assessment_question)
  end

  def calculate!
    scores = calculate_dimension_scores

    primary_type = determine_primary_type(scores)
    secondary_trait = determine_secondary_trait(scores, primary_type)

    profile = @user.identity_profile || @user.build_identity_profile
    profile.update!(
      direction_score: scores["Direction / Clarity"] || 0,
      discipline_score: scores["Discipline / Execution"] || 0,
      emotional_awareness_score: scores["Emotional Awareness"] || 0,
      spiritual_alignment_score: scores["Spiritual Alignment"] || 0,
      primary_type: primary_type,
      secondary_trait: secondary_trait,
      assessment_taken_at: Time.current
    )
    profile
  end

  private

  def calculate_dimension_scores
    dimension_totals = Hash.new(0)
    dimension_counts = Hash.new(0)

    @responses.each do |response|
      dimension = response.assessment_question.dimension
      dimension_totals[dimension] += response.score
      dimension_counts[dimension] += 1
    end

    dimension_totals.each_with_object({}) do |(dimension, total), scores|
      scores[dimension] = (total.to_f / dimension_counts[dimension]).round(2)
    end
  end

  def determine_primary_type(scores)
    # Drifter: Low Direction ( < 3)
    # Dreamer: High Direction, Low Discipline ( > 3 Dir, < 3 Disc)
    # Fighter: Low Discipline, but trying? (Legacy logic often maps this to specific imbalances)
    # Seeker: High Spiritual

    # Simple logic for now:
    max_dimension = scores.max_by { |_, v| v }&.first

    case max_dimension
    when "Direction / Clarity"
      scores["Discipline / Execution"] < 3 ? "Dreamer" : "Fighter"
    when "Discipline / Execution"
      "Fighter"
    when "Emotional Awareness"
      "Seeker" # Or specific emotional type
    when "Spiritual Alignment"
      "Seeker"
    else
      "Drifter"
    end
  end

  def determine_secondary_trait(scores, primary_type)
    # Find the second highest or an interesting imbalance
    sorted = scores.sort_by { |_, v| -v }
    sorted.second&.first || "None"
  end
end
