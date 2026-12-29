import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';

enum QuizDifficulty {
  easy('Easy', 'Basics for new voters', Icons.eco_rounded),
  medium('Medium', 'Forms, IDs & processes', Icons.trending_up_rounded),
  hard('Hard', 'Systems & safeguards', Icons.workspace_premium_rounded);

  const QuizDifficulty(this.label, this.subtitle, this.icon);
  final String label;
  final String subtitle;
  final IconData icon;

  String get prefKey => 'quiz_best_$name';
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final QuizDifficulty difficulty;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

const List<QuizQuestion> kQuizQuestions = [
  // Easy
  QuizQuestion(
    id: 'e1',
    difficulty: QuizDifficulty.easy,
    question: 'What is the minimum legal age to vote in India?',
    options: ['16 years', '18 years', '21 years', '25 years'],
    correctIndex: 1,
    explanation:
        'Citizens aged 18 or older on the qualifying date are eligible to register and vote.',
  ),
  QuizQuestion(
    id: 'e2',
    difficulty: QuizDifficulty.easy,
    question: 'What is the toll-free official Voter Helpline number?',
    options: ['100', '1098', '1950', '1800'],
    correctIndex: 2,
    explanation:
        'Dial 1950 for official Election Commission assistance with registration, roll lookup, and corrections.',
  ),
  QuizQuestion(
    id: 'e3',
    difficulty: QuizDifficulty.easy,
    question: 'Where is indelible ink applied when you vote?',
    options: [
      'Right thumb',
      'Left index finger',
      'Right index finger',
      'Left palm',
    ],
    correctIndex: 1,
    explanation:
        'Indelible ink is applied to the left index finger to ensure every voter casts only one ballot.',
  ),
  // Medium
  QuizQuestion(
    id: 'm1',
    difficulty: QuizDifficulty.medium,
    question: 'Which form is used for new voter registration?',
    options: ['Form 4', 'Form 6', 'Form 7', 'Form 10'],
    correctIndex: 1,
    explanation:
        'Form 6 is used by first-time voters to apply for inclusion of their name in the electoral roll.',
  ),
  QuizQuestion(
    id: 'm2',
    difficulty: QuizDifficulty.medium,
    question: 'Which form is used to correct details or update address on a Voter ID?',
    options: ['Form 6', 'Form 8', 'Form 12', 'Form 15'],
    correctIndex: 1,
    explanation:
        'Form 8 handles corrections to name, DOB, photo, shifting of residence, and replacement EPIC cards.',
  ),
  QuizQuestion(
    id: 'm3',
    difficulty: QuizDifficulty.medium,
    question: 'What does e-EPIC stand for?',
    options: [
      'Electronic Election Portal Info Code',
      'Electronic Electors Photo Identity Card',
      'Eligible Elector Personal ID Card',
      'Election Entry Pass ID Card',
    ],
    correctIndex: 1,
    explanation:
        'e-EPIC is the official digital PDF version of the Electors Photo Identity Card.',
  ),
  // Hard
  QuizQuestion(
    id: 'h1',
    difficulty: QuizDifficulty.hard,
    question: 'What is the main purpose of a VVPAT unit?',
    options: [
      'Counts votes via internet',
      'Prints a temporary slip for the voter to verify their vote',
      'Replaces the voter roll register',
      'Sends SMS alerts to candidates',
    ],
    correctIndex: 1,
    explanation:
        'VVPAT displays a paper confirmation slip briefly inside a transparent window so voters can verify their vote was recorded correctly.',
  ),
  QuizQuestion(
    id: 'h2',
    difficulty: QuizDifficulty.hard,
    question: 'Under First-Past-The-Post (FPTP), who wins a constituency seat?',
    options: [
      'Candidate with the highest number of valid votes',
      'Candidate appointed by the governor',
      'Candidate with exactly 75% votes',
      'Oldest candidate on the ballot',
    ],
    correctIndex: 0,
    explanation:
        'In FPTP elections, the candidate who secures the highest number of valid votes in the constituency wins the seat.',
  ),
  QuizQuestion(
    id: 'h3',
    difficulty: QuizDifficulty.hard,
    question: 'Why is the secret ballot considered essential in democracy?',
    options: [
      'It speeds up printing ballots',
      'It protects voters from pressure and keeps choices confidential',
      'It lets others vote for you',
      'It removes the need for photo IDs',
    ],
    correctIndex: 1,
    explanation:
        'A secret ballot ensures no one knows who you voted for, safeguarding free and independent choice.',
  ),
];

List<QuizQuestion> questionsForDifficulty(QuizDifficulty difficulty) {
  return kQuizQuestions.where((q) => q.difficulty == difficulty).toList();
}

const String _kCompletedQuizzesKey = 'quiz_completed_count';

class QuizProgressState {
  const QuizProgressState({
    this.bestScores = const {},
    this.completedQuizzes = 0,
  });

  final Map<QuizDifficulty, int> bestScores;
  final int completedQuizzes;

  int bestFor(QuizDifficulty difficulty) => bestScores[difficulty] ?? 0;

  int get totalBestCorrect =>
      bestScores.values.fold<int>(0, (sum, score) => sum + score);

  int get totalQuestions => kQuizQuestions.length;

  double get mastery =>
      totalQuestions == 0 ? 0 : (totalBestCorrect / totalQuestions).clamp(0, 1);
}

final quizProgressProvider =
    NotifierProvider<QuizProgressController, QuizProgressState>(
  QuizProgressController.new,
);

class QuizProgressController extends Notifier<QuizProgressState> {
  @override
  QuizProgressState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final scores = <QuizDifficulty, int>{};
    for (final d in QuizDifficulty.values) {
      final saved = prefs.getInt(d.prefKey);
      if (saved != null) scores[d] = saved;
    }
    return QuizProgressState(
      bestScores: scores,
      completedQuizzes: prefs.getInt(_kCompletedQuizzesKey) ?? 0,
    );
  }

  Future<void> recordResult(QuizDifficulty difficulty, int score) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final nextScores = Map<QuizDifficulty, int>.from(state.bestScores);
    final currentBest = nextScores[difficulty] ?? 0;
    if (score > currentBest) {
      nextScores[difficulty] = score;
      await prefs.setInt(difficulty.prefKey, score);
    }
    final nextCompleted = state.completedQuizzes + 1;
    await prefs.setInt(_kCompletedQuizzesKey, nextCompleted);

    state = QuizProgressState(
      bestScores: nextScores,
      completedQuizzes: nextCompleted,
    );
  }

  Future<void> resetProgress() async {
    final prefs = ref.read(sharedPreferencesProvider);
    for (final d in QuizDifficulty.values) {
      await prefs.remove(d.prefKey);
    }
    await prefs.remove(_kCompletedQuizzesKey);
    state = const QuizProgressState();
  }
}
