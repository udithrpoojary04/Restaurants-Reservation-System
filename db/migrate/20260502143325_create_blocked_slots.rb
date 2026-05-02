# frozen_string_literal: true

# Migration to create the blocked_slots table
# Admin can block specific time slots for tables
class CreateBlockedSlots < ActiveRecord::Migration[8.1]
  def change
    create_table :blocked_slots do |t|
      t.references :table, null: false, foreign_key: true # Which table is blocked
      t.date :date, null: false                            # On which date
      t.string :time_slot, null: false                     # Which time slot

      t.timestamps
    end

    # Ensure uniqueness: same table can't have duplicate blocks
    add_index :blocked_slots, [:table_id, :date, :time_slot], unique: true,
              name: "index_blocked_slots_on_table_date_time_slot"
  end
end
