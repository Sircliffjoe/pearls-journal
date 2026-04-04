class HomeController < ApplicationController
  allow_unauthenticated_access only: :index

  def index
    if authenticated?
      if current_user.onboarding_completed?
        redirect_to dashboard_path
      else
        redirect_to onboarding_path
      end
    end
  end
end
