class StaticPagesController < ApplicationController
  allow_unauthenticated_access only: %i[ pricing features about contact ]
  def pricing
  end

  def features
  end

  def about
  end

  def contact
  end
end
