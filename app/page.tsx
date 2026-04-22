'use client';

import { useState } from 'react';
import UserForm from '@/components/UserForm';
import CategorySelection from '@/components/CategorySelection';
import QuizScreen from '@/components/QuizScreen';
import ResultsScreen from '@/components/ResultsScreen';

export type AppState = 'form' | 'categories' | 'quiz' | 'results';

export interface User {
  id: number;
  name: string;
  phone: string;
}

export interface QuizResult {
  attemptId: number;
  score: number;
  totalQuestions: number;
  responses: Array<{
    question_id: number;
    selected_answer: string;
    is_correct: boolean;
    question_text: string;
    option_a: string;
    option_b: string;
    option_c: string;
    option_d: string;
    correct_answer: string;
  }>;
}

export default function Home() {
  const [appState, setAppState] = useState<AppState>('form');
  const [user, setUser] = useState<User | null>(null);
  const [selectedCategoryId, setSelectedCategoryId] = useState<number | null>(null);
  const [quizResult, setQuizResult] = useState<QuizResult | null>(null);

  const handleUserFormSubmit = (userData: User) => {
    setUser(userData);
    setAppState('categories');
  };

  const handleCategorySelect = (categoryId: number) => {
    setSelectedCategoryId(categoryId);
    setAppState('quiz');
  };

  const handleQuizComplete = (result: QuizResult) => {
    setQuizResult(result);
    setAppState('results');
  };

  const handleRetakeQuiz = () => {
    setSelectedCategoryId(null);
    setAppState('categories');
  };

  const handleNewUser = () => {
    setUser(null);
    setSelectedCategoryId(null);
    setQuizResult(null);
    setAppState('form');
  };

  return (
    <main className="min-h-screen py-8">
      <div className="container mx-auto px-4 max-w-4xl">
        <div className="mb-8">
          <h1 className="text-4xl font-bold text-center text-gray-900 mb-2">Quiz Master</h1>
          <p className="text-center text-gray-600">Test your knowledge across multiple categories</p>
        </div>

        {appState === 'form' && <UserForm onSubmit={handleUserFormSubmit} />}
        {appState === 'categories' && user && <CategorySelection onSelect={handleCategorySelect} userName={user.name} />}
        {appState === 'quiz' && user && selectedCategoryId && (
          <QuizScreen userId={user.id} categoryId={selectedCategoryId} onComplete={handleQuizComplete} />
        )}
        {appState === 'results' && quizResult && user && (
          <ResultsScreen result={quizResult} onRetake={handleRetakeQuiz} onNewUser={handleNewUser} userName={user.name} />
        )}
      </div>
    </main>
  );
}
