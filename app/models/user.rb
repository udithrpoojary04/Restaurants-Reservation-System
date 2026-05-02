# frozen_string_literal: true

# User model with Devise authentication and role-based access
# Roles: :user (default) and :admin
class User < ApplicationRecord
  # Devise modules for authentication
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Role enum: 0 = user, 1 = admin
  enum :role, { user: 0, admin: 1 }

  # Associations
  has_many :reservations, dependent: :destroy

  # Set default role on creation
  after_initialize :set_default_role, if: :new_record?

  private

  # Ensure new users get the 'user' role by default
  def set_default_role
    self.role ||= :user
  end
end
