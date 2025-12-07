# Clear existing data
User.destroy_all
Trip.destroy_all
Participant.destroy_all
Expense.destroy_all
ExpenseShare.destroy_all

# Create sample user
user = User.create!(
  email: "demo@example.com",
  password: "password123",
  password_confirmation: "password123"
)

puts "Created user: #{user.email}"

# Create sample trip
trip = user.trips.create!(
  name: "Summer Vacation 2024",
  start_date: Date.new(2024, 7, 1),
  end_date: Date.new(2024, 7, 7)
)

puts "Created trip: #{trip.name}"

# Create participants
alice = trip.participants.create!(name: "Alice")
bob = trip.participants.create!(name: "Bob")
charlie = trip.participants.create!(name: "Charlie")

puts "Created participants: #{trip.participants.pluck(:name).join(', ')}"

# Create expenses with various sharing scenarios

# Expense 1: Dinner shared by all
expense1 = trip.expenses.create!(
  description: "Dinner at Restaurant",
  amount: 150.00,
  date: Date.new(2024, 7, 1),
  paid_by_id: alice.id
)
expense1.expense_shares.create!(participant_id: alice.id)
expense1.expense_shares.create!(participant_id: bob.id)
expense1.expense_shares.create!(participant_id: charlie.id)

# Expense 2: Hotel room shared by Alice and Bob
expense2 = trip.expenses.create!(
  description: "Hotel Room (2 nights)",
  amount: 300.00,
  date: Date.new(2024, 7, 1),
  paid_by_id: bob.id
)
expense2.expense_shares.create!(participant_id: alice.id)
expense2.expense_shares.create!(participant_id: bob.id)

# Expense 3: Gas shared by all
expense3 = trip.expenses.create!(
  description: "Gas for Road Trip",
  amount: 75.50,
  date: Date.new(2024, 7, 2),
  paid_by_id: charlie.id
)
expense3.expense_shares.create!(participant_id: alice.id)
expense3.expense_shares.create!(participant_id: bob.id)
expense3.expense_shares.create!(participant_id: charlie.id)

# Expense 4: Groceries shared by all
expense4 = trip.expenses.create!(
  description: "Groceries for Breakfast",
  amount: 45.25,
  date: Date.new(2024, 7, 3),
  paid_by_id: alice.id
)
expense4.expense_shares.create!(participant_id: alice.id)
expense4.expense_shares.create!(participant_id: bob.id)
expense4.expense_shares.create!(participant_id: charlie.id)

# Expense 5: Movie tickets - only Alice and Charlie
expense5 = trip.expenses.create!(
  description: "Movie Tickets",
  amount: 28.00,
  date: Date.new(2024, 7, 4),
  paid_by_id: charlie.id
)
expense5.expense_shares.create!(participant_id: alice.id)
expense5.expense_shares.create!(participant_id: charlie.id)

puts "Created #{trip.expenses.count} expenses"

# Display summary
puts "\n=== Trip Summary ==="
puts "Trip: #{trip.name}"
puts "Participants: #{trip.participants.count}"
puts "Expenses: #{trip.expenses.count}"
puts "\nTotal Spent per Participant:"
trip.total_spent_per_participant.each do |participant_id, amount|
  participant = trip.participants.find(participant_id)
  puts "  #{participant.name}: $#{sprintf("%.2f", amount)}"
end
puts "\nTotal Owed per Participant:"
trip.total_owed_per_participant.each do |participant_id, amount|
  participant = trip.participants.find(participant_id)
  puts "  #{participant.name}: $#{sprintf("%.2f", amount)}"
end
puts "\nSettlement Transactions:"
trip.settlement_transactions.each do |transaction|
  puts "  #{transaction[:from].name} → #{transaction[:to].name}: $#{sprintf("%.2f", transaction[:amount])}"
end

puts "\n✅ Seed data created successfully!"
puts "Login with: demo@example.com / password123"

