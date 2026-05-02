# frozen_string_literal: true

# Reservation model - represents a table booking by a user
class Reservation < ApplicationRecord
  # Predefined time slots for the restaurant
  TIME_SLOTS = [
    "10:00 - 12:00",
    "12:00 - 14:00",
    "14:00 - 16:00",
    "16:00 - 18:00",
    "18:00 - 20:00",
    "20:00 - 22:00"
  ].freeze

  # Associations
  belongs_to :table
  belongs_to :user

  # Status enum: 0 = confirmed, 1 = cancelled
  enum :status, { confirmed: 0, cancelled: 1 }

  # Validations
  validates :customer_name, presence: true
  validates :contact_info, presence: true
  validates :date, presence: true
  validates :time_slot, presence: true, inclusion: { in: TIME_SLOTS, message: "is not a valid time slot" }

  # Prevent double booking: same table + date + time_slot
  validates :table_id, uniqueness: {
    scope: [:date, :time_slot],
    message: "is already booked for this date and time slot"
  }

  # Custom validation: don't allow past dates
  validate :date_cannot_be_in_the_past

  # Delegate restaurant info for convenience
  delegate :restaurant, to: :table, allow_nil: true

  private

  # Ensure reservation date is not in the past
  def date_cannot_be_in_the_past
    if date.present? && date < Date.today
      errors.add(:date, "can't be in the past")
    end
  end
end
