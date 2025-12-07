# How to Run Split the Bill

## Prerequisites

Make sure you have:
- Ruby 2.6.10 (or compatible version)
- Bundler gem installed
- SQLite3 (usually comes with macOS/Linux)

## Step-by-Step Setup

### 1. Navigate to the project directory
```bash
cd "/Users/shayansmacbook/Ruby on Rails Project/split_the_bill"
```

### 2. Install Ruby dependencies
```bash
bundle install
```

This will install all required gems including Rails 7.0, SQLite3, bcrypt, etc.

### 3. Create the database
```bash
rails db:create
```

### 4. Run database migrations
```bash
rails db:migrate
```

This creates all the tables (users, trips, participants, expenses, expense_shares).

### 5. Seed the database with sample data
```bash
rails db:seed
```

This creates:
- A demo user (email: `demo@example.com`, password: `password123`)
- A sample trip with 3 participants
- 5 sample expenses with various sharing scenarios

### 6. Start the Rails server
```bash
rails server
```

Or use the shorter version:
```bash
rails s
```

The server will start on **http://localhost:3000**

### 7. Open in your browser

Visit: **http://localhost:3000**

You'll see the login page. Use:
- **Email:** `demo@example.com`
- **Password:** `password123`

## Quick Start (All Commands at Once)

```bash
cd "/Users/shayansmacbook/Ruby on Rails Project/split_the_bill"
bundle install
rails db:create db:migrate db:seed
rails server
```

Then open http://localhost:3000 in your browser.

## Troubleshooting

### If `bundle install` fails:
- Make sure Ruby 2.6.10 is installed: `ruby -v`
- Try: `gem install bundler` first

### If `rails db:create` fails:
- Make sure SQLite3 is installed
- On macOS: Usually pre-installed
- On Linux: `sudo apt-get install sqlite3 libsqlite3-dev`

### If port 3000 is already in use:
- Use a different port: `rails server -p 3001`
- Or stop the other process using port 3000

### If you get permission errors:
- Make sure you have write permissions in the project directory
- Check that the `db/` directory exists and is writable

## What to Expect

After running the setup:
1. You'll see the login page
2. Login with the demo credentials
3. You'll see "My Trips" page with one sample trip
4. Click "View Details" to see the trip dashboard
5. You can:
   - View participants and expenses
   - See calculated totals and balances
   - View settlement suggestions
   - Add new trips, participants, and expenses

## Stopping the Server

Press `Ctrl + C` in the terminal where the server is running.

