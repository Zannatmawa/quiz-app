const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const bodyParser = require('body-parser');
require('dotenv').config();

const app = express();
app.use(cors());

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// MySQL Connection Pool
const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'quiz_app',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
});

// Test database connection
pool.getConnection()
  .then(conn => {
    console.log('MySQL connected successfully');
    conn.release();
  })
  .catch(err => {
    console.error('MySQL connection failed:', err);
  });

// ==================== Routes ====================

// 1. Register User
app.post('/api/register', async (req, res) => {
  try {
    const { name, phone } = req.body;
    if (!name || !phone) {
      return res.status(400).json({ error: 'Name and phone are required' });
    }

    const conn = await pool.getConnection();

    // Check if phone already exists
    const [existing] = await conn.query('SELECT id FROM users WHERE phone = ?', [phone]);

    if (existing.length > 0) {
      conn.release();
      return res.status(400).json({ error: 'Phone number already registered' });
    }

    // Insert new user
    const [result] = await conn.query('INSERT INTO users (name, phone) VALUES (?, ?)', [name, phone]);
    conn.release();

    res.status(201).json({ id: result.insertId, name, phone });
  } catch (error) {
    console.error('Register error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});
app.get('/api/users', async (req, res) => {
  try {
    const conn = await pool.getConnection();

    const [users] = await conn.query(
      'SELECT id, name, phone FROM users'
    );

    conn.release();

    res.json(users);
  } catch (error) {
    console.error('Get users error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});
app.get('/api/users/:id', async (req, res) => {
  try {
    const { id } = req.params;

    const conn = await pool.getConnection();

    const [user] = await conn.query(
      'SELECT id, name, phone FROM users WHERE id = ?',
      [id]
    );

    conn.release();

    if (user.length === 0) {
      return res.status(404).json({ error: 'User not found' });
    }

    res.json(user[0]);
  } catch (error) {
    console.error('Get user error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});
// 2. Get Categories
app.get('/api/categories', async (req, res) => {
  try {
    const conn = await pool.getConnection();
    const [categories] = await conn.query('SELECT id, name, description FROM categories');
    conn.release();

    res.json(categories);
  } catch (error) {
    console.error('Get categories error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// 3. Get Random 10 Questions for a Category
app.get('/api/questions/:categoryId', async (req, res) => {
  try {
    const { categoryId } = req.params;

    const conn = await pool.getConnection();
    const [questions] = await conn.query(
      `SELECT id, question_text, option_a, option_b, option_c, option_d 
       FROM questions 
       WHERE category_id = ? 
       ORDER BY RAND() 
       LIMIT 10`,
      [categoryId]
    );
    conn.release();

    if (questions.length === 0) {
      return res.status(404).json({ error: 'No questions found for this category' });
    }

    res.json(questions);
  } catch (error) {
    console.error('Get questions error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// 4. Submit Quiz Answers
app.post('/api/submit-quiz', async (req, res) => {
  try {
    const { userId, categoryId, answers } = req.body;

    if (!userId || !categoryId || !answers || !Array.isArray(answers)) {
      return res.status(400).json({ error: 'Invalid request data' });
    }

    const conn = await pool.getConnection();

    // Create quiz attempt
    const [attemptResult] = await conn.query(
      'INSERT INTO quiz_attempts (user_id, category_id, total_questions) VALUES (?, ?, ?)',
      [userId, categoryId, answers.length]
    );

    const attemptId = attemptResult.insertId;
    let score = 0;

    // Process each answer
    for (const answer of answers) {
      const { questionId, selectedAnswer } = answer;

      // Get correct answer
      const [question] = await conn.query(
        'SELECT correct_answer FROM questions WHERE id = ?',
        [questionId]
      );

      const isCorrect = question[0].correct_answer === selectedAnswer;
      if (isCorrect) score++;

      // Store response
      await conn.query(
        'INSERT INTO user_responses (attempt_id, question_id, selected_answer, is_correct) VALUES (?, ?, ?, ?)',
        [attemptId, questionId, selectedAnswer, isCorrect]
      );
    }

    // Update score
    await conn.query('UPDATE quiz_attempts SET score = ? WHERE id = ?', [score, attemptId]);

    conn.release();

    res.json({ attemptId, score, totalQuestions: answers.length });
  } catch (error) {
    console.error('Submit quiz error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// 5. Get Quiz Results with Correct Answers
app.get('/api/results/:attemptId', async (req, res) => {
  try {
    const { attemptId } = req.params;

    const conn = await pool.getConnection();

    // Get attempt details
    const [attempt] = await conn.query(
      'SELECT score, total_questions FROM quiz_attempts WHERE id = ?',
      [attemptId]
    );

    if (attempt.length === 0) {
      conn.release();
      return res.status(404).json({ error: 'Attempt not found' });
    }

    // Get all responses with question details
    const [responses] = await conn.query(
      `SELECT 
        ur.question_id,
        ur.selected_answer,
        ur.is_correct,
        q.question_text,
        q.option_a,
        q.option_b,
        q.option_c,
        q.option_d,
        q.correct_answer
       FROM user_responses ur
       JOIN questions q ON ur.question_id = q.id
       WHERE ur.attempt_id = ?`,
      [attemptId]
    );

    conn.release();

    res.json({
      score: attempt[0].score,
      totalQuestions: attempt[0].total_questions,
      responses: responses,
    });
  } catch (error) {
    console.error('Get results error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// 6. Get User Quiz History
app.get('/api/history/:userId', async (req, res) => {
  try {
    const { userId } = req.params;

    const conn = await pool.getConnection();
    const [history] = await conn.query(
      `SELECT qa.id, c.name as category, qa.score, qa.total_questions, qa.created_at
       FROM quiz_attempts qa
       JOIN categories c ON qa.category_id = c.id
       WHERE qa.user_id = ?
       ORDER BY qa.created_at DESC`,
      [userId]
    );

    conn.release();

    res.json(history);
  } catch (error) {
    console.error('Get history error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// ==================== Server ====================

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
