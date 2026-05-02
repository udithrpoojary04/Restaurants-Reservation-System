# frozen_string_literal: true

# Migration to create the reservations table
class CreateReservations < ActiveRecord::Migration[8.1]
  def change
    create_table :reservations do |t|
      t.string :customer_name, null: false    # Name of the customer
      t.string :contact_info, null: false     # Phone or email
      t.date :date, null: false               # Reservation date
      t.string :time_slot, null: false        # Time slot (e.g., "10:00 - 12:00")
      t.integer :status, default: 0, null: false # 0=confirmed, 1=cancelled
      t.references :table, null: false, foreign_key: true  # Which table
      t.references :user, null: false, foreign_key: true    # Which user booked

      t.timestamps
    end

    # Prevent double booking: same table + date + time_slot must be unique
    # Only for confirmed reservations (handled at model level)
    add_index :reservations, [:table_id, :date, :time_slot], unique: true,
              name: "index_reservations_on_table_date_time_slot"
  end
end
