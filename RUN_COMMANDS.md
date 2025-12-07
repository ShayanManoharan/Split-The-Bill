# Commands to Run Split the Bill

## Quick Start (Copy & Paste All)

```bash
cd "/Users/shayansmacbook/Ruby on Rails Project/split_the_bill"
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

Then open: **http://localhost:3000**

---

## Step-by-Step Commands

### 1. Navigate to project
```bash
cd "/Users/shayansmacbook/Ruby on Rails Project/split_the_bill"
```

### 2. Install dependencies
```bash
bundle install
```

### 3. Create database
```bash
bin/rails db:create
```

### 4. Run migrations
```bash
bin/rails db:migrate
```

### 5. Seed sample data
```bash
bin/rails db:seed
```

### 6. Start server
```bash
bin/rails server
```

Or shorter:
```bash
bin/rails s
```

### 7. Open in browser
Visit: **http://localhost:3000**

**Login with:**
- Email: `demo@example.com`
- Password: `password123`

---

## Alternative: Using `bundle exec`

If `bin/rails` doesn't work, use:

```bash
bundle exec rails db:create
bundle exec rails db:migrate
bundle exec rails db:seed
bundle exec rails server
```

---

## Stop the Server

Press `Ctrl + C` in the terminal

---

## Troubleshooting

### If `bundle install` fails:
- Make sure you have Ruby 3.4.7 installed
- Install with: `rbenv install 3.4.7` or `rvm install 3.4.7`

### If `bin/rails` command not found:
- Use `bundle exec rails` instead
- Or make sure you're in the project directory

### If port 3000 is busy:
```bash
bin/rails server -p 3001
```

