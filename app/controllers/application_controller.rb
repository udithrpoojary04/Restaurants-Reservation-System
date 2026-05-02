# frozen_string_literal: true

# Base controller for the application
# Handles authentication and role-based redirects
class ApplicationController < ActionController::Base
  # Require login for all pages (except Devise pages)
  before_action :authenticate_user!

  # Allow only browser requests (no API)
  allow_browser versions: :modern

  # Permit additional Devise parameters (for sign up)
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # After sign in, redirect based on user role
  def after_sign_in_path_for(resource)
    if resource.admin?
      admin_dashboard_path
    else
      user_dashboard_path
    end
  end

  # After sign out, redirect to root
  def after_sign_out_path_for(_resource_or_scope)
    root_path
  end

  # Allow name fields during Devise sign up
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:role])
  end

  # Helper to check if current user is admin
  def require_admin!
    unless current_user&.admin?
      redirect_to user_dashboard_path, alert: "Access denied. Admin only."
    end
  end
end
