# frozen_string_literal: true

# Table model - represents a dining table within a restaurant
class Table < ApplicationRecord
  # Associations
  belongs_to :restaurant
  has_many :reservations, dependent: :destroy
  has_many :blocked_slots, dependent: :destroy

  # Validations
  validates :table_number, presence: true,
            uniqueness: { scope: :restaurant_id, message: "already exists in this restaurant" }
  validates :capacity, presence: true,
            numericality: { greater_than: 0, message: "must be at least 1" }

  # Returns tables that are available (not booked and not blocked)
  # for a given restaurant, date, and time slot
  def self.available_for(restaurant_id, date, time_slot)
    # Find table IDs that are already booked (confirmed) for this date/time
    booked_table_ids = Reservation.where(
      date: date,
      time_slot: time_slot,
      status: :confirmed
    ).joins(:table)
     .where(tables: { restaurant_id: restaurant_id })
     .pluck(:table_id)

    # Find table IDs that are blocked by admin for this date/time
    blocked_table_ids = BlockedSlot.where(
      date: date,
      time_slot: time_slot
    ).joins(:table)
     .where(tables: { restaurant_id: restaurant_id })
     .pluck(:table_id)

    # Return tables NOT in either list
    excluded_ids = booked_table_ids + blocked_table_ids
    where(restaurant_id: restaurant_id).where.not(id: excluded_ids).order(:table_number)
  end
end
