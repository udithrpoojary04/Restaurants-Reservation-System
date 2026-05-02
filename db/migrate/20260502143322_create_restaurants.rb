# frozen_string_literal: true

# Migration to create the restaurants table
class CreateRestaurants < ActiveRecord::Migration[8.1]
  def change
    create_table :restaurants do |t|
      t.string :name, null: false     # Restaurant name
      t.string :location, null: false # Restaurant location/address

      t.timestamps
    end
  end
end
