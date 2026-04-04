Rails.application.routes.draw do
  resource :registration, only: [ :new, :create ], controller: "registrations"
  resources :static_pages, only: [] do
    collection do
      get :pricing
      get :features
      get :about
      get :contact
    end
  end
  get "analytics/index"
  get "monthly_reflections/index"
  get "monthly_reflections/show"
  get "monthly_reflections/new"
  get "monthly_reflections/create"
  get "weekly_reviews/index"
  get "weekly_reviews/show"
  get "weekly_reviews/new"
  get "weekly_reviews/create"
  get "goals/index"
  get "goals/new"
  get "goals/create"
  get "goals/edit"
  get "goals/update"
  get "goals/show"
  get "habits/index"
  get "habits/new"
  get "habits/create"
  get "habits/edit"
  get "habits/update"
  get "habits/toggle"
  get "journal_entries/index"
  get "journal_entries/show"
  get "journal_entries/new"
  get "journal_entries/create"
  get "journal_entries/edit"
  get "journal_entries/update"
  get "dashboard/index"
  get "onboarding/show"
  get "onboarding/update"
  get "home/index"
  resource :session
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"

  resource :onboarding, only: [ :show, :update ], controller: "onboarding"

  get "dashboard", to: "dashboard#index", as: :dashboard

  resources :journal_entries
  resources :habits do
    member do
      patch :toggle
    end
  end
  resources :goals
  resources :weekly_reviews
  resources :monthly_reflections
  get "analytics", to: "analytics#index", as: :analytics
end
