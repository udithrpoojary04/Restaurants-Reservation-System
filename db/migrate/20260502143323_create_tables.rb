# frozen_string_literal: true

# Migration to create the tables (dining tables) table
class CreateTables < ActiveRecord::Migration[8.1]
  def change
    create_table :tables do |t|
      t.integer :table_number, null: false   # Table number within restaurant
      t.integer :capacity, null: false       # Seating capacity
      t.references :restaurant, null: false, foreign_key: true # Belongs to a restaurant

      t.timestamps
    end

    # Ensure unique table numbers within each restaurant
    add_index :tables, [:restaurant_id, :table_number], unique: true
  end
end
