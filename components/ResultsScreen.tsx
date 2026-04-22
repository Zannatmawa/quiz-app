'use client';

import { useState } from 'react';
import { QuizResult } from '@/app/page';

interface ResultsScreenProps {
  result: QuizResult;
  onRetake: () => void;
  onNewUser: () => void;
  userName: string;
}

export default function ResultsScreen({
  result,
  onRetake,
  onNewUser,
  userName,
}: ResultsScreenProps) {
  const [expandedQuestion, setExpandedQuestion] = useState<number | null>(null);

  const percentage = Math.round((result.score / result.totalQuestions) * 100);
  const getPerformanceMessage = () => {
    if (percentage === 100) return 'Perfect Score! Outstanding!';
    if (percentage >= 80) return 'Excellent! Great job!';
    if (percentage >= 60) return 'Good! Keep learning!';
    if (percentage >= 40) return 'Not bad! Study more!';
    return 'Keep practicing!';
  };

  const getPerformanceColor = () => {
    if (percentage >= 80) return 'text-green-600';
    if (percentage >= 60) return 'text-blue-600';
    if (percentage >= 40) return 'text-yellow-600';
    return 'text-red-600';
  };

  return (
    <div className="max-w-3xl mx-auto">
      {/* Score Card */}
      <div className="bg-white rounded-lg shadow-lg p-8 mb-8 text-center">
        <h2 className="text-3xl font-bold text-gray-900 mb-4">Quiz Complete!</h2>
        <p className="text-gray-600 mb-6">Great job, {userName}!</p>

        <div className="mb-8">
          <div className="flex justify-center mb-4">
            <div className="relative w-40 h-40">
              <svg className="w-full h-full transform -rotate-90" viewBox="0 0 100 100">
                <circle
                  cx="50"
                  cy="50"
                  r="45"
                  fill="none"
                  stroke="#e5e7eb"
                  strokeWidth="8"
                />
                <circle
                  cx="50"
                  cy="50"
                  r="45"
                  fill="none"
                  stroke="#2563eb"
                  strokeWidth="8"
                  strokeDasharray={`${percentage * 2.827} 282.7`}
                  strokeLinecap="round"
                />
              </svg>
              <div className="absolute inset-0 flex items-center justify-center">
                <div className="text-center">
                  <div className={`text-4xl font-bold ${getPerformanceColor()}`}>
                    {percentage}%
                  </div>
                  <div className="text-sm text-gray-600 mt-1">
                    {result.score}/{result.totalQuestions}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <p className={`text-xl font-semibold ${getPerformanceColor()}`}>
            {getPerformanceMessage()}
          </p>
        </div>

        {/* Action Buttons */}
        <div className="flex gap-4 justify-center">
          <button
            onClick={onRetake}
            className="px-6 py-3 bg-blue-600 hover:bg-blue-700 text-white font-semibold rounded-lg transition"
          >
            Retake Quiz
          </button>
          <button
            onClick={onNewUser}
            className="px-6 py-3 bg-gray-600 hover:bg-gray-700 text-white font-semibold rounded-lg transition"
          >
            Start as New User
          </button>
        </div>
      </div>

      {/* Detailed Results */}
      <div className="bg-white rounded-lg shadow-lg overflow-hidden">
        <div className="bg-gradient-to-r from-blue-600 to-indigo-600 px-8 py-4">
          <h3 className="text-2xl font-bold text-white">Answer Review</h3>
        </div>

        <div className="divide-y">
          {result.responses.map((response, index) => {
            const isCorrect = response.is_correct;
            const isExpanded = expandedQuestion === response.question_id;

            return (
              <div key={response.question_id} className="p-6">
                <button
                  onClick={() =>
                    setExpandedQuestion(isExpanded ? null : response.question_id)
                  }
                  className="w-full text-left flex items-start gap-4 hover:bg-gray-50 -m-6 p-6"
                >
                  {/* Status Icon */}
                  <div
                    className={`flex-shrink-0 w-10 h-10 rounded-full flex items-center justify-center font-bold text-white ${isCorrect ? 'bg-green-500' : 'bg-red-500'
                      }`}
                  >
                    {isCorrect ? '✓' : '✗'}
                  </div>

                  {/* Question Text */}
                  <div className="flex-grow">
                    <p className="font-semibold text-gray-900 mb-1">
                      Question {index + 1}: {response.question_text}
                    </p>
                    <p className="text-sm text-gray-600">
                      {isCorrect
                        ? `You answered correctly: ${response.selected_answer}`
                        : `You answered: ${response.selected_answer || '(No answer)'}. Correct answer: ${response.correct_answer}`}
                    </p>
                  </div>

                  {/* Arrow Icon */}
                  <div className="flex-shrink-0 text-gray-400">
                    <svg
                      className={`w-5 h-5 transition-transform ${isExpanded ? 'rotate-180' : ''
                        }`}
                      fill="none"
                      stroke="currentColor"
                      viewBox="0 0 24 24"
                    >
                      <path
                        strokeLinecap="round"
                        strokeLinejoin="round"
                        strokeWidth={2}
                        d="M19 14l-7 7m0 0l-7-7m7 7V3"
                      />
                    </svg>
                  </div>
                </button>

                {/* Expanded Details */}
                {isExpanded && (
                  <div className="mt-4 ml-14 pt-4 border-t border-gray-200">
                    <div className="space-y-2">
                      <div className="font-medium text-gray-700">All Options:</div>
                      {['A', 'B', 'C', 'D'].map((option) => {
                        const optionKey =
                          `option_${option.toLowerCase()}` as keyof typeof response;
                        const optionText = response[optionKey];
                        const isUserSelected =
                          response.selected_answer === option;
                        const isCorrectAnswer =
                          response.correct_answer === option;

                        return (
                          <div
                            key={option}
                            className={`p-3 rounded-lg text-sm ${isCorrectAnswer
                              ? 'bg-green-100 text-green-800'
                              : isUserSelected
                                ? 'bg-red-100 text-red-800'
                                : 'bg-gray-100 text-gray-800'
                              }`}
                          >
                            <span className="font-semibold">{option}.</span>{' '}
                            {optionText}
                            {isCorrectAnswer && (
                              <span className="ml-2 font-semibold">✓ Correct</span>
                            )}
                            {isUserSelected && !isCorrectAnswer && (
                              <span className="ml-2 font-semibold">✗ Your answer</span>
                            )}
                          </div>
                        );
                      })}
                    </div>
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
