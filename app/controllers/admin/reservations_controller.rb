# frozen_string_literal: true

module Admin
  # Admin Reservations Controller - View all reservations
  class ReservationsController < ApplicationController
    before_action :require_admin!

    # GET /admin/reservations
    def index
      @reservations = Reservation.order(date: :desc, created_at: :desc)
                                 .includes(:user, table: :restaurant)

      # Optional filters
      if params[:status].present?
        @reservations = @reservations.where(status: params[:status])
      end

      if params[:restaurant_id].present?
        @reservations = @reservations.joins(table: :restaurant)
                                     .where(restaurants: { id: params[:restaurant_id] })
      end

      if params[:date].present?
        @reservations = @reservations.where(date: params[:date])
      end

      @restaurants = Restaurant.order(:name) # For filter dropdown
    end
  end
end
