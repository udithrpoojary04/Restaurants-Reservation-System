# frozen_string_literal: true

module Admin
  # Admin Dashboard Controller
  # Shows overview stats for the admin
  class DashboardController < ApplicationController
    before_action :require_admin!

    # GET /admin/dashboard
    def index
      @total_restaurants = Restaurant.count
      @total_tables = Table.count
      @total_reservations = Reservation.count
      @confirmed_reservations = Reservation.confirmed.count
      @cancelled_reservations = Reservation.cancelled.count
      @today_reservations = Reservation.confirmed.where(date: Date.today).count
      @recent_reservations = Reservation.order(created_at: :desc).limit(5)
                                        .includes(table: :restaurant)
    end
  end
end
