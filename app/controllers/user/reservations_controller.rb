# frozen_string_literal: true

# User Reservations Controller - Book tables, view history, cancel bookings
class User::ReservationsController < ApplicationController
    # GET /user/reservations - Booking history
    def index
      @reservations = current_user.reservations
                                  .order(date: :desc, created_at: :desc)
                                  .includes(table: :restaurant)
    end

    # GET /user/reservations/new - Booking form
    def new
      @reservation = Reservation.new
      @restaurants = Restaurant.order(:name)
    end

    # POST /user/reservations - Create a reservation
    def create
      @reservation = current_user.reservations.build(reservation_params)

      if @reservation.save
        redirect_to user_reservations_path,
                    notice: "Reservation confirmed! Table ##{@reservation.table.table_number} at #{@reservation.table.restaurant.name} on #{@reservation.date.strftime('%B %d, %Y')} (#{@reservation.time_slot})."
      else
        @restaurants = Restaurant.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    # PATCH /user/reservations/:id/cancel - Cancel a reservation
    def cancel
      @reservation = current_user.reservations.find(params[:id])

      if @reservation.confirmed?
        @reservation.update(status: :cancelled)
        redirect_to user_reservations_path,
                    notice: "Reservation cancelled successfully."
      else
        redirect_to user_reservations_path,
                    alert: "This reservation is already cancelled."
      end
    end

    # GET /user/available_tables - AJAX endpoint for available tables
    # Returns available tables as JSON for the booking form
    def available_tables
      if params[:restaurant_id].present? && params[:date].present? && params[:time_slot].present?
        tables = Table.available_for(params[:restaurant_id], params[:date], params[:time_slot])
        render json: tables.map { |t|
          { id: t.id, table_number: t.table_number, capacity: t.capacity }
        }
      else
        render json: []
      end
    end

    private

    def reservation_params
      params.require(:reservation).permit(:customer_name, :contact_info, :date, :time_slot, :table_id)
    end
  end
