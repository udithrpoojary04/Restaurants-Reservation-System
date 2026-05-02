# frozen_string_literal: true

Rails.application.routes.draw do
  # ========================================
  # Devise authentication routes
  # ========================================
  devise_for :users

  # ========================================
  # Root / Landing page
  # ========================================
  root "pages#home"

  # ========================================
  # Admin namespace - restricted to admin users
  # ========================================
  namespace :admin do
    # Admin dashboard
    get "dashboard", to: "dashboard#index"

    # Restaurant management (CRUD) with nested tables and blocked slots
    resources :restaurants do
      resources :tables, except: [:index, :show]
      resources :blocked_slots, only: [:create, :destroy]
    end

    # View all reservations
    resources :reservations, only: [:index]
  end

  # ========================================
  # User namespace - for regular users
  # ========================================
  namespace :user do
    # User dashboard
    get "dashboard", to: "dashboard#index"

    # Reservations (book, view history, cancel)
    resources :reservations, only: [:index, :new, :create] do
      member do
        patch :cancel
      end
    end

    # AJAX endpoint: fetch available tables for booking form
    get "available_tables", to: "reservations#available_tables"
  end

  # ========================================
  # Health check
  # ========================================
  get "up" => "rails/health#show", as: :rails_health_check
end
