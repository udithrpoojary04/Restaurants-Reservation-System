# frozen_string_literal: true

# Restaurant model - represents a dining establishment
class Restaurant < ApplicationRecord
  # Associations
  has_many :tables, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :location, presence: true
end
