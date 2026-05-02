# frozen_string_literal: true

# ===========================================
# Seed file for Restaurant Reservation System
# ===========================================
# Run: rails db:seed

puts "🌱 Seeding database..."

# ---- Clear existing data ----
Reservation.destroy_all
BlockedSlot.destroy_all
Table.destroy_all
Restaurant.destroy_all
User.destroy_all

# ---- Create Admin User ----
admin = User.create!(
  email: "admin@restaurant.com",
  password: "password123",
  password_confirmation: "password123",
  role: :admin
)
puts "✅ Admin created: #{admin.email} (password: password123)"

# ---- Create Sample User ----
user = User.create!(
  email: "user@restaurant.com",
  password: "password123",
  password_confirmation: "password123",
  role: :user
)
puts "✅ User created: #{user.email} (password: password123)"

# ---- Create Restaurants ----
restaurants_data = [
  { name: "The Grand Kitchen", location: "Downtown, New York" },
  { name: "Spice Garden", location: "Midtown, Chicago" },
  { name: "Ocean Breeze", location: "Beachfront, Miami" }
]

restaurants = restaurants_data.map do |data|
  Restaurant.create!(data).tap { |r| puts "🏪 Restaurant: #{r.name}" }
end

# ---- Create Tables for each restaurant ----
capacities = [2, 4, 4, 6, 8]

restaurants.each do |restaurant|
  5.times do |i|
    table = restaurant.tables.create!(
      table_number: i + 1,
      capacity: capacities[i]
    )
    puts "   🪑 Table ##{table.table_number} (#{table.capacity} seats) at #{restaurant.name}"
  end
end

puts ""
puts "=" * 50
puts "🎉 Seeding complete!"
puts "=" * 50
puts ""
puts "📧 Admin Login:  admin@restaurant.com / password123"
puts "📧 User Login:   user@restaurant.com / password123"
puts ""
puts "🏪 #{Restaurant.count} restaurants with #{Table.count} tables created."
puts ""
