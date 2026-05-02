# frozen_string_literal: true

# BlockedSlot model - admin can block specific time slots for tables
class BlockedSlot < ApplicationRecord
  # Associations
  belongs_to :table

  # Validations
  validates :date, presence: true
  validates :time_slot, presence: true, inclusion: { in: Reservation::TIME_SLOTS }
  validates :table_id, uniqueness: {
    scope: [:date, :time_slot],
    message: "already has this slot blocked"
  }
end
