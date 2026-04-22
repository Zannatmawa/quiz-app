# Quick Start Guide - Quiz Master

Get the app running in 5 minutes!

## Step 1: Setup MySQL Database (2 minutes)

Make sure MySQL is running, then run:

```bash
mysql -u root -p < scripts/setup-database.sql
```

Enter your MySQL password when prompted. This creates the database and loads 150 questions.

## Step 2: Configure Environment

```bash
cp .env.example .env.local
```

Edit `.env.local` and update the password if needed:
```
DB_PASSWORD=your_mysql_password
```

## Step 3: Install Dependencies

```bash
pnpm install
```

## Step 4: Start Backend Server

Open Terminal 1 and run:
```bash
node server.js
```

You should see: `MySQL connected successfully` and `Server running on port 5000`

## Step 5: Start Frontend Server

Open Terminal 2 and run:
```bash
pnpm dev
```

Frontend will start on `http://localhost:3000`

## Step 6: Open in Browser

Navigate to: `http://localhost:3000`

Done! You're ready to use Quiz Master!

---

## Complete User Flow

1. **Enter your details** - Name and phone number
2. **Select a category** - Science, History, or Geography
3. **Answer 10 questions** - Multiple choice questions randomly selected
4. **View results** - Score, performance rating, and detailed answer review
5. **Retake quiz** - Try another category or create a new user

## Database Check

To verify the database was set up correctly:

```bash
mysql -u root -p quiz_app
```

Then run:
```sql
-- Check tables created
SHOW TABLES;

-- Check number of questions per category
SELECT category_id, COUNT(*) as count FROM questions GROUP BY category_id;

-- View categories
SELECT * FROM categories;
```

## Troubleshooting

**Can't connect to MySQL?**
- Ensure MySQL service is running: `mysql -u root -p`
- Check credentials in `.env.local`

**Backend not responding?**
- Make sure both servers are running
- Check `http://localhost:5000/api/categories` returns data

**Frontend shows errors?**
- Check browser console (F12)
- Verify `NEXT_PUBLIC_API_URL` in `.env.local`

---

Enjoy your quiz app!
