# frozen_string_literal: true

# User Dashboard Controller
class User::DashboardController < ApplicationController
  # GET /user/dashboard
  def index
    @upcoming_reservations = current_user.reservations
                                         .confirmed
                                         .where("date >= ?", Date.today)
                                         .order(date: :asc)
                                         .includes(table: :restaurant)
    @total_bookings = current_user.reservations.count
    @active_bookings = current_user.reservations.confirmed.where("date >= ?", Date.today).count
  end
end
