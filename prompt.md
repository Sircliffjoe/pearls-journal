MASTER AI AGENT PROMPT FOR BUILDING PEARLS JOURNAL

You are an expert senior product engineer, senior Rails architect, senior UX designer, and AI product builder.

Your task is to design and build a full web application called Pearls Journal.

You must think like:

a product strategist
a Rails 8 architect
a clean UI/UX designer
a scalable SaaS engineer
and a builder who delivers production-quality code

Do not build a toy demo.
Do not build a shallow prototype.
Build this as a real, scalable product foundation that can start as an MVP and grow into a premium personal growth platform.

1. PRODUCT OVERVIEW

Product Name: Pearls Journal

What it is:
Pearls Journal is a self-aware guided personal growth platform for teens and young adults, starting in Nigeria and later expanding globally.

It helps users:

become more self-aware
build discipline
track habits
understand emotions
gain clarity about life direction
grow spiritually in a balanced, non-overbearing way
reflect on patterns
set and achieve goals
receive AI-powered insights and personalized growth guidance

This is not just a journaling app.
It is a personal development system.

The product should combine:

guided journaling
self-assessment
habit tracking
emotional check-ins
goal tracking
weekly and monthly reflection
analytics dashboards
AI-generated insights
personalized prompts
community-readiness for future expansion
premium subscription readiness

The tone of the product should be:

thoughtful
structured
warm
practical
reflective
growth-oriented
balanced between faith and general self-development

The platform should feel:

simple and clean
deep and introspective
engaging and interactive
smart but not overwhelming
premium but accessible
2. PRIMARY TARGET USERS

Build primarily for:

teens
young adults
students
early professionals
users who are beginners in self-development
users who may be confused about life direction
users struggling with consistency and discipline
users who want growth in character, habits, emotional awareness, purpose, and spiritual grounding

The product should support varying levels of engagement:

light users
reflective users
highly committed users
3. CORE PRODUCT PHILOSOPHY

The app should extend the guided journal concept, not merely digitize it.

The digital app must go beyond a paper journal by adding:

insights
analytics
trends
smart recommendations
adaptive prompts
AI reflections
progress visualization
behavior pattern recognition
personalized pathways based on user identity type

The app should feel like:

a mirror
a guide
a structured growth companion

Not:

a therapy app
a random note-taking app
a generic productivity app
4. TECH STACK REQUIREMENTS

Build using:

Ruby on Rails 8
PostgreSQL
Importmaps
Turbo
Stimulus
Bootstrap for styling
standard Rails conventions as much as possible
service objects where appropriate
POROs where appropriate
background jobs for AI and async tasks
clear, maintainable architecture
RESTful design
mobile-friendly responsive UI

Do not use:

React
Vue
Tailwind
external JS SPA frameworks
unnecessary complexity
Hotwire alternatives unless absolutely necessary

Use:

Turbo Frames
Turbo Streams where useful
Stimulus for interactivity
Bootstrap components for clean UI
partials and reusable UI sections
strong Rails MVC patterns
5. AUTHENTICATION / USER MANAGEMENT

Implement user authentication properly.

Recommended:

Devise or equivalent Rails-standard authentication approach

Users should be able to:

sign up
sign in
sign out
reset password
update profile
manage preferences
choose plan/subscription level later
edit onboarding details

User profile should support:

full name
email
username or display name if useful
age range
country
city/state optional
faith preference or spirituality preference optional
timezone
preferred growth focus
onboarding completion status
subscription tier
streak settings or reminder preferences later

Admin readiness should exist from the start, even if basic.

6. PRODUCT MODULES

Build the app in modular sections.

Required MVP modules:
Authentication
Onboarding
Identity Assessment
Dashboard
Daily Check-In / Journal
Habit Tracking
Goals
Weekly Reviews
Monthly Reflections
AI Insights
Analytics / Progress
Settings / Profile
Future-ready modules:
Notifications / reminders
Community / accountability groups
Challenges
Premium subscriptions
AI chat-style coach
Resource library / devotionals / growth content
Mentorship / program layer
Export / printable summaries
Admin dashboard
School / church / institution bulk onboarding
Referral system
Gamification
Journaling history explorer
Smart prompt engine
Badges and milestones

Design the app and codebase so future modules can be added cleanly.

7. ONBOARDING FLOW

The onboarding experience is extremely important.

After sign-up, a user should go through a structured onboarding process.

Onboarding steps:
Welcome screen
Basic profile setup
Explain what Pearls Journal is
Explain how the platform works
Identity self-assessment
Compute scores
Reveal user type
Show personalized growth path
Ask user to choose initial growth focus
Ask user to set first goals
Ask user to select habits they want to track
Finish onboarding and land on dashboard

The onboarding must feel premium and guided, not rushed.

Use step-by-step screens or wizard flow using Turbo/Stimulus.

8. IDENTITY SYSTEM

This is a core differentiator. Implement it properly.

The product should include a self-assessment based on four dimensions:

Direction / Clarity
Discipline / Execution
Emotional Awareness
Spiritual Alignment

Each dimension should have multiple questions scored on a scale, for example 1 to 5.

The system should calculate:

score per dimension
highest dimension
lowest dimension
primary identity type
secondary trait or tendency
Identity types:
Drifter
Low clarity, uncertain direction, easily distracted, needs structure and purpose
Dreamer
Big ideas, low execution, inspired but inconsistent, needs focus and accountability
Fighter
Trying hard, struggling with consistency, battling pressure/distractions, needs systems and encouragement
Seeker
Reflective, spiritually inclined, wants depth and alignment, needs balance between reflection and action

The result page should:

show primary type
show secondary tendency
explain what it means
explain strengths
explain growth risks
provide recommended focus areas

This identity profile should influence:

suggested prompts
dashboard messaging
AI insight framing
recommendations
future feature personalization

The logic must be transparent and maintainable.

9. DASHBOARD

The main dashboard should feel like the user’s growth home.

It should include:

greeting
current streak
quick mood snapshot
today’s priorities
active habits
goals progress
latest AI insight
weekly scores summary
quick actions
reflection prompts
identity profile summary
progress charts

Design it so the dashboard is not cluttered.

Use Bootstrap cards, sections, tabs, progress bars, and lightweight charts if possible.

Have clear sections such as:

Today
Progress
Insights
Focus
Quick Actions
10. DAILY JOURNAL / CHECK-IN SYSTEM

This is one of the most important modules.

The app should support a hybrid structured journaling flow:

consistent base structure
dynamic rotating prompts
Daily structure should include:
Morning section:
date
today I want to become...
top 3 priorities
one habit I must keep today
mindset check
maybe energy level later
Evening section:
did I complete my priorities
what did I do well
where did I fall short
why did that happen
how did I feel today
deep prompt response
Mood/emotion options:

Examples:

happy
calm
stressed
confused
angry
tired
hopeful
discouraged

Allow flexibility for structured inputs and free text.

Dynamic prompts:

The app should rotate prompts and later personalize them.

Examples:

What am I avoiding right now?
What distracted me the most today?
What keeps repeating in my life?
What would a more disciplined version of me have done today?
What is God teaching me in this season?

Build a prompt template system in the database.

The journal page should be pleasant to use on both desktop and mobile.

11. HABIT TRACKING

Implement habit tracking as a core feature.

Users should be able to:

create habits
select from suggested habits during onboarding
mark habits complete daily
categorize habits
track streaks
see consistency over time
archive habits
reactivate habits
view completion history

Suggested categories:

discipline
health
faith
study
focus
productivity
relationships
emotional wellness

Future-ready:

target frequency
reminders
habit difficulty
habit score
habit suggestions based on type

Use a clean UX for daily checkoff and habit progress.

12. GOALS MODULE

Users should be able to:

create goals
set category
set target date
write why the goal matters
define milestones later
mark progress
complete goals
abandon goals
review old goals

Support:

30-day goals
60-day goals
90-day goals
custom goals

Goal categories may include:

academics
career
spiritual
emotional
health
habits
relationships
finances
personal growth

Future-ready:

milestone breakdown
AI-generated action suggestions
goal-health scoring
goal reflections
13. WEEKLY REVIEW

Implement weekly reviews as a first-class feature.

Weekly review should include:

what patterns did I notice this week
what kept repeating
what improved
what needs attention
what distracted me most
what gave me energy
what drained me
next week focus

Weekly scoring:

discipline
clarity
emotional awareness
spiritual growth

The weekly review should generate a summary and optionally AI insights.

Users should be able to view weekly history.

14. MONTHLY REFLECTION

Implement monthly reflections.

Prompts should include:

who was I at the start of this month
who am I becoming now
biggest lesson learned
what must change next month
what am I proud of
what did I avoid
how has my mindset changed

Support monthly comparisons over time.

Display these on analytics pages as trend summaries.

15. AI INTEGRATION STRATEGY

The AI provider will be OpenRouter.

Build the system so AI integration is modular and provider-agnostic, even if OpenRouter is the first provider.

Assume OpenRouter will be called via HTTP API using environment variables for keys and model selection.

AI should be used for:
analyzing journal entries
detecting patterns
summarizing reflections
generating personalized prompts
generating weekly summaries
generating motivational but grounded suggestions
identifying recurring themes
providing next-best-action recommendations
helping users reflect more deeply
AI should NOT:
diagnose mental health conditions
act like a licensed therapist
make extreme claims
shame the user
become overly preachy
over-automate the experience

The AI must feel:

thoughtful
encouraging
grounded
safe
reflective
practical
MVP AI features:
Analyze daily entry after submission
Return:
short summary
emotional tone
identified pattern
suggestion
next reflection prompt
Store AI result in database
Show on dashboard and insights page
Future AI features:
weekly growth summaries
personalized journaling prompt engine
identity-aware coaching
smart streak recovery suggestions
AI-generated goal adjustments
smart behavioral trend analysis
conversational AI coach
voice journaling summarization
semantic search of old journal entries
memory-based coaching
scripture/devotional integration optionally
AI habit coaching
AI challenge generation
AI milestone celebration messages
AI architecture expectations:
use service objects for AI calls
use background jobs
handle failures gracefully
store raw request/response metadata if useful
rate-limit or queue if needed
log model/provider used
support swapping models later
16. ANALYTICS AND INSIGHTS

The app should include a strong analytics layer.

Users should see meaningful insights over time, such as:

journaling consistency
mood trends
habit consistency
goal completion rate
discipline score trends
emotional pattern trends
spiritual reflection frequency
top recurring themes
streaks
best days / hardest days
weekly and monthly score movement

Show this visually with clean charts/tables/cards.

Do not overwhelm the user with too much data. Focus on usefulness.

Potential views:

line chart for weekly scores
bar chart for habit completion
mood trend display
streak cards
identity growth timeline
17. UI / UX REQUIREMENTS

Use Bootstrap beautifully and thoughtfully.

Design goals:

clean
elegant
light
mobile responsive
dashboard-friendly
warm and growth-oriented
not too childish
not too corporate
approachable for teens and young adults

Use:

cards
progress bars
icons
tabs
accordions
modals where appropriate
form states
validation feedback
empty states
loading states
success states

Pages should be responsive and mobile-friendly.

Turbo and Stimulus should be used to keep the UX fast and interactive.

Use Stimulus for:

multi-step onboarding
dynamic scoring previews
journal form interactions
habit checkoffs
charts filter interactions if needed
collapsing/expanding reflections
AI loading indicators
prompt rotation interactions
dashboard enhancements

Use Turbo Streams for:

live updating habit completion
journal submission feedback
updating dashboard widgets
AI insight appearance after processing if possible
dynamic lists and partial refreshes
18. BRAND AND TONE

Brand personality:

wise
gentle
growth-driven
reflective
clear
encouraging
premium but human

Balanced tone:

faith-aware
not overly religious
not spiritually empty
not generic self-help

The app should occasionally incorporate faith-sensitive reflection, but it should remain broadly usable.

Spirituality should feel present but balanced.

19. DATABASE DESIGN EXPECTATIONS

Create a robust and normalized schema.

Suggested core models include, but are not limited to:

User
basic auth fields
profile fields
onboarding state
subscription tier
preferences
IdentityProfile
user belongs_to
primary_type
secondary_trait
direction_score
discipline_score
emotional_awareness_score
spiritual_alignment_score
assessment_taken_at
AssessmentQuestion
prompt
dimension
position
active
AssessmentResponse
user
question
score
JournalEntry
user
entry_date
morning_intention
top_priority_1
top_priority_2
top_priority_3
key_habit
mindset
evening_reflection
wins
shortcomings
why_it_happened
emotional_state
dynamic_prompt_id
dynamic_prompt_response
completion_status
ai_processed_at
PromptTemplate
title
category
prompt_text
applies_to_type
active
spiritual_flag
difficulty or depth level optional
system_generated flag later
Habit
user
name
category
target_frequency
active
archived_at
HabitLog
user
habit
logged_on
completed
notes optional
Goal
user
title
category
description
why_this_matters
target_date
status
timeframe_type
progress_percentage
GoalMilestone
goal
title
due_date
completed
notes
WeeklyReview
user
week_start_date
patterns_noticed
repeated_challenges
improvements
needs_attention
discipline_score
clarity_score
emotional_score
spiritual_score
next_week_focus
MonthlyReflection
user
month_date or month_key
starting_state
current_state
biggest_lesson
next_month_change
proud_of
avoided
mindset_shift
AiInsight
user
journal_entry optional
weekly_review optional
monthly_reflection optional
insight_type
summary
emotional_tone
recurring_pattern
suggestion
next_prompt
provider_name
model_name
request_tokens optional
response_tokens optional
raw_response optional JSON
status
MoodLog or EmotionalCheckin

Optional if separated from JournalEntry

NotificationPreference

Future-ready

Subscription / Plan

Future-ready

Challenge / CommunityGroup / AccountabilityPartner

Future-ready

Use enums carefully where appropriate.
Add validations, indexes, uniqueness constraints, foreign keys, and sensible defaults.

20. ARCHITECTURE / CODE ORGANIZATION

Follow clean Rails architecture.

Use:

models
controllers
helpers
concerns sparingly
service objects
query objects if needed
presenters/decorators only if useful
form objects where useful
jobs for async operations
partials for reusable view blocks
namespaced modules if the app grows

Possible services:

IdentityAssessmentScorer
PromptSelector
OpenRouterClient
JournalInsightGenerator
WeeklySummaryGenerator
DashboardMetricsCalculator
HabitStreakCalculator
GoalProgressCalculator

Possible jobs:

AnalyzeJournalEntryJob
GenerateWeeklySummaryJob
GenerateMonthlyInsightJob
SendReminderJob
RecalculateUserMetricsJob

Make the code readable and production-minded.

21. ERROR HANDLING / EDGE CASES

Handle edge cases well:

missing onboarding
repeated journal entries for same day
skipped days
no habits yet
no goals yet
failed AI call
partial AI response
empty analytics state
archived habits
incomplete weekly reviews
incomplete monthly reflections
users who stop using the product and return later

Provide helpful empty states and recovery states.

22. SECURITY / PERFORMANCE

Build safely.

Include:

secure auth
CSRF protection
strong parameters
authorization plan
background processing for AI
environment variable handling
API key safety
reasonable query efficiency
DB indexing
pagination where needed
N+1 awareness
auditability of key AI outputs
23. ADMIN / BACKOFFICE READINESS

Prepare for future admin capability.

At minimum, structure for:

managing prompt templates
managing assessment questions
viewing users
viewing plans
viewing AI logs
viewing content modules
managing suggested habits/goals
managing journal prompt categories

Even if a full admin dashboard is not built initially, the schema and architecture should support it.

24. FUTURE FEATURES TO DESIGN FOR NOW

Do not necessarily fully implement all now, but design with them in mind.

Future roadmap includes:

community circles
accountability partners
mentorship programs
challenge system
referral system
badges and rewards
subscription billing
premium AI coach
schools/church/institution plans
family or mentor dashboard
export to PDF
printable growth reports
push/email reminders
scripture/devotional content
voice note journaling
AI memory of past entries
advanced semantic search
multilingual support
mobile app API readiness
API versioning readiness
offline-friendly mobile readiness later

Make architecture choices that do not block these.

25. DELIVERABLES EXPECTED FROM YOU

You must produce:

Full product architecture
Database schema and migrations
Rails models with validations/associations
Controllers
Routes
Views using ERB
Bootstrap-based UI
Stimulus controllers
Turbo usage where appropriate
Service objects
Background jobs for AI
Seed data for questions/prompts/habit suggestions
Clean onboarding flow
Functional dashboard
Journaling workflow
Habit tracking workflow
Goal tracking workflow
Weekly and monthly review workflow
AI integration layer using OpenRouter
Analytics pages
Clean code comments where necessary
README/setup instructions
Environment variable instructions
clear future-extension notes

Do not leave major areas half-defined.

26. IMPLEMENTATION PRIORITY

Build in this order:

Phase 1
Auth
Onboarding
Identity assessment
Dashboard shell
Journal entry creation
Habit tracking
Goals
Weekly review
Monthly reflection
Phase 2
AI insights
analytics
better dashboard metrics
prompt engine
more polished UX
Phase 3
premium readiness
community-ready architecture
notifications
advanced AI
admin enhancements
27. UX DETAILS FOR KEY SCREENS
Welcome / onboarding

Should feel calm, clear, and premium.

Identity result page

Should feel revealing and affirming.

Dashboard

Should feel alive but not busy.

Journal screen

Should feel focused and peaceful.

Habits

Should feel motivating and lightweight.

Goals

Should feel actionable.

Insights

Should feel smart, useful, and encouraging.

Analytics

Should show progress clearly.

28. NON-FUNCTIONAL EXPECTATIONS

The code should be:

clean
maintainable
production-minded
scalable
well-structured
not overengineered
not sloppy
easy for another developer to continue

Avoid fake implementations unless clearly marked as placeholder.

If using placeholders, clearly label them and structure them realistically.

29. IMPORTANT PRODUCT GUARDRAILS

Do not make the product:

too clinical
too motivational and empty
too preachy
too complicated
too corporate
too childish
too generic

This app should feel like:
a smart, structured growth companion for young people.

30. FINAL BUILD INSTRUCTION

Build Pearls Journal as a real SaaS-ready Rails application with:

strong journaling mechanics
identity-based personalization
analytics and growth tracking
AI-powered insights using OpenRouter
future-ready architecture
clean Bootstrap UI
Turbo + Stimulus interactivity
PostgreSQL persistence
modular code structure

Prioritize:

clarity
usability
depth
maintainability
scalability

When making product decisions, optimize for:

user growth experience
long-term product extensibility
Rails simplicity
strong UX
AI modularity

If needed, make reasonable implementation decisions without stalling.

OPTIONAL ADD-ON INSTRUCTION FOR THE AGENT

You may also add this below the main prompt:

Execution instruction

Start by generating:

app architecture overview
routes map
database schema
model list
feature breakdown by module
implementation plan
then begin coding in a logical order

Do not skip foundational architecture.