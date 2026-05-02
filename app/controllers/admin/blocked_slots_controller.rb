# frozen_string_literal: true

module Admin
  # Admin Blocked Slots Controller - Block/unblock time slots for tables
  class BlockedSlotsController < ApplicationController
    before_action :require_admin!
    before_action :set_restaurant

    # POST /admin/restaurants/:restaurant_id/blocked_slots
    def create
      @blocked_slot = BlockedSlot.new(blocked_slot_params)

      if @blocked_slot.save
        redirect_to admin_restaurant_path(@restaurant),
                    notice: "Time slot blocked successfully."
      else
        redirect_to admin_restaurant_path(@restaurant),
                    alert: "Failed to block slot: #{@blocked_slot.errors.full_messages.join(', ')}"
      end
    end

    # DELETE /admin/restaurants/:restaurant_id/blocked_slots/:id
    def destroy
      @blocked_slot = BlockedSlot.find(params[:id])
      @blocked_slot.destroy
      redirect_to admin_restaurant_path(@restaurant),
                  notice: "Time slot unblocked successfully."
    end

    private

    def set_restaurant
      @restaurant = Restaurant.find(params[:restaurant_id])
    end

    def blocked_slot_params
      params.require(:blocked_slot).permit(:table_id, :date, :time_slot)
    end
  end
end
