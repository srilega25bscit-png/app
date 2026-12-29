import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/quiz_controller.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  QuizDifficulty? _activeDifficulty;
  List<QuizQuestion> _questions = const [];
  int _questionIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  void _startQuiz(QuizDifficulty difficulty) {
    setState(() {
      _activeDifficulty = difficulty;
      _questions = questionsForDifficulty(difficulty);
      _questionIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = _questions[_questionIndex];
    setState(() {
      _selectedOption = index;
      if (index == question.correctIndex) {
        _score++;
      }
    });
  }

  Future<void> _nextQuestion() async {
    if (_questionIndex < _questions.length - 1) {
      setState(() {
        _questionIndex++;
        _selectedOption = null;
      });
      return;
    }
    if (_activeDifficulty != null) {
      await ref
          .read(quizProgressProvider.notifier)
          .recordResult(_activeDifficulty!, _score);
    }
    setState(() => _finished = true);
  }

  void _exitSession() {
    setState(() {
      _activeDifficulty = null;
      _questions = const [];
      _questionIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(quizProgressProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (_activeDifficulty != null) {
              _exitSession();
            } else if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
        ),
        title: Text(
          _activeDifficulty == null
              ? 'Voter Knowledge Quiz'
              : '${_activeDifficulty!.label} Quiz',
        ),
        actions: [
          if (_activeDifficulty == null && progress.completedQuizzes > 0)
            TextButton(
              onPressed: () =>
                  ref.read(quizProgressProvider.notifier).resetProgress(),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 760,
          child: _activeDifficulty == null
              ? _buildLobby(context, progress)
              : (_finished
                  ? _buildResults(context)
                  : _buildQuestion(context)),
        ),
      ),
    );
  }

  Widget _buildLobby(BuildContext context, QuizProgressState progress) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final masteryPercent = (progress.mastery * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          gradient: true,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Quizzes Completed: ${progress.completedQuizzes}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                '$masteryPercent% Learning Mastery',
                style: textTheme.headlineSmall?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${progress.totalBestCorrect} of ${progress.totalQuestions} questions mastered across all difficulty levels.',
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress.mastery,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.25),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Choose Difficulty Level'),
        for (final difficulty in QuizDifficulty.values) ...[
          AppCard(
            onTap: () => _startQuiz(difficulty),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(difficulty.icon, color: colorScheme.primary),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(difficulty.label, style: textTheme.titleMedium),
                      Text(difficulty.subtitle, style: textTheme.bodySmall),
                      const SizedBox(height: 4),
                      Text(
                        'Best score: ${progress.bestFor(difficulty)} / ${questionsForDifficulty(difficulty).length}',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.play_arrow_rounded),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final question = _questions[_questionIndex];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;
    final ratio = (_questionIndex + 1) / _questions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Question ${_questionIndex + 1} of ${_questions.length}',
              style: textTheme.titleSmall,
            ),
            const Spacer(),
            Text(
              'Score: $_score',
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(value: ratio, minHeight: 6),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(question.question, style: textTheme.titleLarge),
        ),
        const SizedBox(height: AppSpacing.md),
        for (int i = 0; i < question.options.length; i++) ...[
          _OptionTile(
            label: question.options[i],
            answered: answered,
            isSelected: _selectedOption == i,
            isCorrect: i == question.correctIndex,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (answered) ...[
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isCorrect ? Icons.check_circle_rounded : Icons.info_rounded,
                  color: isCorrect ? AppColors.success : AppColors.primaryBlue,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isCorrect ? 'Correct!' : 'Explanation',
                        style: textTheme.titleMedium?.copyWith(
                          color: isCorrect
                              ? AppColors.success
                              : AppColors.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(question.explanation, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: _questionIndex < _questions.length - 1
                ? 'Next Question'
                : 'View Results',
            icon: Icons.arrow_forward_rounded,
            onPressed: _nextQuestion,
          ),
        ],
      ],
    );
  }

  Widget _buildResults(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = _questions.length;
    final percent = total == 0 ? 0 : ((_score / total) * 100).round();
    final message = percent >= 100
        ? 'Outstanding! You mastered this level.'
        : percent >= 67
            ? 'Great job! Keep building your civic knowledge.'
            : 'Good try! Review the guides and retry to improve.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          gradient: true,
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                size: 56,
                color: Colors.white,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                '$_score / $total ($percent%)',
                style: textTheme.displaySmall?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message,
                style: textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.92),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: 'Retry ${_activeDifficulty!.label} Quiz',
          icon: Icons.replay_rounded,
          onPressed: () => _startQuiz(_activeDifficulty!),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: 'Choose Another Level',
          icon: Icons.grid_view_rounded,
          outlined: true,
          onPressed: _exitSession,
        ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.answered,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  final String label;
  final bool answered;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    Color? borderColor;
    Color? fillColor;
    IconData icon = Icons.circle_outlined;
    Color iconColor = colorScheme.outline;

    if (answered) {
      if (isCorrect) {
        borderColor = AppColors.success;
        fillColor = AppColors.success.withValues(alpha: 0.08);
        icon = Icons.check_circle_rounded;
        iconColor = AppColors.success;
      } else if (isSelected) {
        borderColor = AppColors.error;
        fillColor = AppColors.error.withValues(alpha: 0.08);
        icon = Icons.cancel_rounded;
        iconColor = AppColors.error;
      }
    }

    return Material(
      color: fillColor ?? colorScheme.surface,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: InkWell(
        onTap: answered ? null : onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(
              color: borderColor ?? colorScheme.outline,
              width: borderColor != null ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(label, style: textTheme.bodyLarge)),
            ],
          ),
        ),
      ),
    );
  }
}
