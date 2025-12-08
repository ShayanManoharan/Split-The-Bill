# Split the Bill

A Ruby on Rails 7 web application that helps groups track shared expenses during trips and determine who owes whom.

## Features

- User authentication (signup/login)
- Create and manage trips
- Add participants to trips
- Track expenses with:
  - Description, amount, date
  - Who paid for the expense
  - Who shares the cost
- Automatic calculation of:
  - Total spent per participant
  - Total owed per participant
  - Settlement transactions (minimum payments to settle all debts)
- Interactive expense share calculator (real-time updates)

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Create and migrate the database:
   ```bash
   rails db:create
   rails db:migrate
   ```

3. Seed sample data:
   ```bash
   rails db:seed
   ```

4. Start the server:
   ```bash
   rails server
   ```

5. Visit http://localhost:3000

## Sample Login

After seeding:
- Email: `demo@example.com`
- Password: `password123`

## Technology Stack

- Ruby on Rails 7.0
- SQLite3 (database)
- Bootstrap 5.3 (styling)
- Vanilla JavaScript (interactive features)
- bcrypt (password hashing)

## Project Structure

- Models: User, Trip, Participant, Expense, ExpenseShare
- Controllers: Users, Sessions, Trips, Participants, Expenses
- Views: Full CRUD interfaces for all resources
- Business Logic: Settlement algorithm in Trip model

## Tested Edge Cases

The application has been tested and verified to handle:

- ✅ **Trips with no participants** - Users can create trips before adding participants
- ✅ **Expenses shared by only 1 person** - Single participant can pay and share expenses
- ✅ **Mixed sharing patterns** - Different expenses shared by different combinations of participants
- ✅ **Large values** - Handles decimal amounts up to 10 digits with 2 decimal places
- ✅ **Trips from multiple users** - Each user only sees their own trips (scoped to current_user)
- ✅ **Access control** - Attempting to access another user's trip results in proper error handling (404 or redirect)
- ✅ **Participant deletion protection** - Cannot delete participants who have assigned expenses
- ✅ **Date validation** - End date must be after start date
- ✅ **Real-time calculations** - JavaScript calculator updates instantly as amount or participants change

