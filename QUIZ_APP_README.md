# Quiz Master - Full Stack Quiz Application

A React + Node.js/Express + MySQL web application where users can take random quizzes across three categories (Science, History, Geography). Each user answers 10 random questions and receives instant feedback with detailed results.

## Architecture

- **Frontend**: Next.js 16 with React 19.2 and Tailwind CSS
- **Backend**: Express.js (Node.js)
- **Database**: MySQL
- **API Communication**: REST API with fetch

## Project Structure

```
├── app/
│   ├── page.tsx           # Main app component with state management
│   ├── layout.tsx         # Root layout
│   └── globals.css        # Global styles
├── components/
│   ├── UserForm.tsx       # User registration form
│   ├── CategorySelection.tsx # Quiz category selector
│   ├── QuizScreen.tsx     # Quiz question display & interaction
│   └── ResultsScreen.tsx  # Results with answer review
├── scripts/
│   └── setup-database.sql # MySQL database schema & seed data
├── server.js              # Express backend API
├── .env.local            # Environment variables (local development)
└── package.json          # Dependencies
```

## Features

1. **User Registration**: Capture user name and phone number
2. **Category Selection**: Choose from 3 categories (Science, History, Geography)
3. **Quiz Interface**:
   - 10 random questions per category (50 available per category)
   - Multiple choice questions (A, B, C, D)
   - Progress tracking with progress bar
   - Question number navigation
   - Answer summary before submission

4. **Results Screen**:
   - Score display with circular progress indicator
   - Performance message based on score percentage
   - Detailed answer review with:
     - Correct/incorrect indicators
     - User's selected answer
     - Correct answer explanation
     - All option details on expansion

5. **Database**:
   - 150 total questions (50 per category)
   - User data persistence
   - Quiz attempt history
   - User responses tracking

## Setup Instructions

### Prerequisites

- Node.js (v18+)
- npm or pnpm
- MySQL server running locally

### Database Setup

1. **Ensure MySQL is running**:
   ```bash
   mysql -u root -p
   ```

2. **Run the database setup script**:
   ```bash
   # From the project root
   mysql -u root -p < scripts/setup-database.sql
   ```

   If prompted for password, enter your MySQL password. The script will:
   - Create the `quiz_app` database
   - Create all required tables
   - Insert 150 seed questions (50 per category)
   - Create necessary indexes

### Environment Configuration

1. **Copy the example env file**:
   ```bash
   cp .env.example .env.local
   ```

2. **Update `.env.local` with your MySQL credentials**:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_mysql_password
   DB_NAME=quiz_app
   PORT=5000
   NEXT_PUBLIC_API_URL=http://localhost:5000
   ```

### Frontend Setup

1. **Install dependencies**:
   ```bash
   pnpm install
   # or npm install
   ```

2. **Start the Next.js development server**:
   ```bash
   pnpm dev
   # or npm run dev
   ```

   The frontend will run on `http://localhost:3000`

### Backend Setup

1. **Start the Express server** (in a new terminal):
   ```bash
   node server.js
   ```

   The backend will run on `http://localhost:5000`

   You should see:
   ```
   MySQL connected successfully
   Server running on port 5000
   ```

### Access the Application

Open your browser and go to:
```
http://localhost:3000
```

## API Endpoints

### 1. Register User
- **POST** `/api/register`
- **Body**: `{ name: string, phone: string }`
- **Response**: `{ id: number, name: string, phone: string }`

### 2. Get Categories
- **GET** `/api/categories`
- **Response**: `[{ id: number, name: string, description: string }]`

### 3. Get Random Questions
- **GET** `/api/questions/:categoryId`
- **Response**: `[{ id: number, question_text: string, option_a: string, option_b: string, option_c: string, option_d: string }]`

### 4. Submit Quiz
- **POST** `/api/submit-quiz`
- **Body**: 
  ```json
  {
    "userId": number,
    "categoryId": number,
    "answers": [{ questionId: number, selectedAnswer: string }]
  }
  ```
- **Response**: `{ attemptId: number, score: number, totalQuestions: number }`

### 5. Get Results with Answers
- **GET** `/api/results/:attemptId`
- **Response**: Contains score, questions, user responses, and correct answers

### 6. Get User History
- **GET** `/api/history/:userId`
- **Response**: `[{ id: number, category: string, score: number, total_questions: number, created_at: string }]`

## Database Schema

### Users Table
```sql
id (INT, PK, AUTO_INCREMENT)
name (VARCHAR 100)
phone (VARCHAR 20, UNIQUE)
created_at (TIMESTAMP)
```

### Categories Table
```sql
id (INT, PK, AUTO_INCREMENT)
name (VARCHAR 100, UNIQUE)
description (TEXT)
```

### Questions Table
```sql
id (INT, PK, AUTO_INCREMENT)
category_id (INT, FK)
question_text (TEXT)
option_a to option_d (VARCHAR 255)
correct_answer (CHAR 1: A, B, C, D)
```

### Quiz Attempts Table
```sql
id (INT, PK, AUTO_INCREMENT)
user_id (INT, FK)
category_id (INT, FK)
score (INT)
total_questions (INT, default 10)
created_at (TIMESTAMP)
```

### User Responses Table
```sql
id (INT, PK, AUTO_INCREMENT)
attempt_id (INT, FK)
question_id (INT, FK)
selected_answer (CHAR 1)
is_correct (BOOLEAN)
```

## Running Both Servers

You need to run both servers simultaneously:

**Terminal 1** (Frontend):
```bash
cd /vercel/share/v0-project
pnpm dev
```

**Terminal 2** (Backend):
```bash
cd /vercel/share/v0-project
node server.js
```

## Troubleshooting

### MySQL Connection Failed
- Ensure MySQL server is running
- Check DB_HOST, DB_USER, DB_PASSWORD in .env.local
- Verify the database exists: `mysql -u root -p quiz_app`

### Backend API Not Responding
- Ensure Express server is running on port 5000
- Check that NEXT_PUBLIC_API_URL in .env.local matches the backend URL
- Look for error messages in the terminal

### CORS Errors
- Verify the Express server has CORS enabled
- Ensure NEXT_PUBLIC_API_URL includes the correct protocol (http://)

### Questions Not Loading
- Verify database setup script ran successfully
- Check that questions table has data: `SELECT COUNT(*) FROM questions;`

## Technologies Used

- **Frontend Framework**: Next.js 16 with React 19.2
- **Styling**: Tailwind CSS
- **Backend Framework**: Express.js
- **Database**: MySQL 8+
- **API**: REST with JSON
- **State Management**: React Hooks (useState, useEffect)
- **HTTP Client**: Fetch API

## Future Enhancements

- User authentication with JWT
- Quiz history dashboard
- Difficulty levels
- Custom question categories
- Timed quizzes
- Leaderboard
- Admin dashboard for managing questions
- Question explanations
- PDF report generation
- Mobile app version

## License

MIT License - Free to use and modify for educational purposes.
