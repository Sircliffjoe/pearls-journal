# Initial Assessment Questions
questions = [
  { prompt: "I have a clear vision for my life.", dimension: "Direction / Clarity", position: 1 },
  { prompt: "I know exactly what I want to achieve in the next 12 months.", dimension: "Direction / Clarity", position: 2 },
  { prompt: "I often feel confused about my purpose.", dimension: "Direction / Clarity", position: 3 },

  { prompt: "I am consistent with my daily habits.", dimension: "Discipline / Execution", position: 4 },
  { prompt: "I finish what I start.", dimension: "Discipline / Execution", position: 5 },
  { prompt: "I struggle to stay focused on one task at a time.", dimension: "Discipline / Execution", position: 6 },

  { prompt: "I can easily identify the emotions I am feeling.", dimension: "Emotional Awareness", position: 7 },
  { prompt: "I understand how my childhood experiences affect my current behavior.", dimension: "Emotional Awareness", position: 8 },
  { prompt: "I often react impulsively when I am stressed.", dimension: "Emotional Awareness", position: 9 },

  { prompt: "I feel a deep sense of connection to God or a higher purpose.", dimension: "Spiritual Alignment", position: 10 },
  { prompt: "My daily actions reflect my core spiritual values.", dimension: "Spiritual Alignment", position: 11 },
  { prompt: "I feel spiritually empty or disconnected.", dimension: "Spiritual Alignment", position: 12 }
]

questions.each do |q|
  AssessmentQuestion.find_or_create_by!(prompt: q[:prompt]) do |question|
    question.dimension = q[:dimension]
    question.position = q[:position]
    question.active = true
  end
end
# Initial Prompt Templates
prompts = [
  { title: "Avoidance", category: "Focus", prompt_text: "What am I avoiding right now?", applies_to_type: "All" },
  { title: "Distraction", category: "Discipline", prompt_text: "What distracted me the most today?", applies_to_type: "Drifter" },
  { title: "Patterns", category: "Reflection", prompt_text: "What keeps repeating in my life?", applies_to_type: "All" },
  { title: "Discipline", category: "Discipline", prompt_text: "What would a more disciplined version of me have done today?", applies_to_type: "Dreamer" },
  { title: "God's Teaching", category: "Faith", prompt_text: "What is God teaching me in this season?", applies_to_type: "Seeker", spiritual_flag: true }
]

prompts.each do |p|
  PromptTemplate.find_or_create_by!(title: p[:title]) do |prompt|
    prompt.category = p[:category]
    prompt.prompt_text = p[:prompt_text]
    prompt.applies_to_type = p[:applies_to_type]
    prompt.active = true
  end
end

# Create Super Admin
User.find_or_create_by!(email_address: "admin@pearlsjournal.com") do |u|
  u.password = "password123"
  u.full_name = "Super Admin"
end

puts "Seed completed: #{AssessmentQuestion.count} questions, #{PromptTemplate.count} prompts, and 1 admin created."
