# frozen_string_literal: true

# Pages controller for the public landing page
class PagesController < ApplicationController
  # No login required for the home page
  skip_before_action :authenticate_user!, only: [:home]

  # GET / - Landing page
  def home
    # If already logged in, redirect to appropriate dashboard
    if user_signed_in?
      if current_user.admin?
        redirect_to admin_dashboard_path
      else
        redirect_to user_dashboard_path
      end
    end
  end
end
