import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/services/user_progress_service.dart';
import '../../../../shared/widgets/rounded_card.dart';
import '../../data/quiz_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];
  static const Color _errorColor = Color(0xFFDC2626);
  static const Color _errorSurface = Color(0xFFFEF2F2);

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final current = QuizData.questions[_currentIndex];
    setState(() {
      _selectedOption = index;
      if (index == current.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= QuizData.questions.length) {
      UserProgressService.instance.recordQuizResult(
        _score,
        QuizData.questions.length,
      );
      setState(() => _finished = true);
    } else {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz & Learn'),
      ),
      body: SafeArea(
        child: _finished ? _buildResults(context) : _buildQuestion(context),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = QuizData.questions.length;
    final question = QuizData.questions[_currentIndex];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;
    final progress = (_currentIndex + 1) / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        // Progress & score bar
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of $total',
              style: textTheme.titleSmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primarySurface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: AppColors.border,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 20),

        // Question card
        RoundedCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  question.category,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                question.question,
                style: textTheme.headlineSmall?.copyWith(
                  fontSize: 19,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Multiple-choice options
        ...List.generate(question.options.length, (index) {
          final isSelected = _selectedOption == index;
          final isOptionCorrect = index == question.correctIndex;

          Color bg = AppColors.surface;
          Color border = AppColors.border;
          Color badgeBg = AppColors.surfaceMuted;
          Color badgeText = AppColors.textSecondary;
          IconData? trailingIcon;
          Color? trailingColor;

          if (answered) {
            if (isOptionCorrect) {
              bg = AppColors.successSurface;
              border = AppColors.success;
              badgeBg = AppColors.success;
              badgeText = AppColors.surface;
              trailingIcon = Icons.check_circle_rounded;
              trailingColor = AppColors.success;
            } else if (isSelected) {
              bg = _errorSurface;
              border = _errorColor;
              badgeBg = _errorColor;
              badgeText = AppColors.surface;
              trailingIcon = Icons.cancel_rounded;
              trailingColor = _errorColor;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: RoundedCard(
              onTap: answered ? null : () => _selectOption(index),
              color: bg,
              borderColor: border,
              borderRadius: 16,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        _optionLabels[index],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: badgeText,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      question.options[index],
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: isSelected || (answered && isOptionCorrect)
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                  if (trailingIcon != null)
                    Icon(trailingIcon, color: trailingColor, size: 22),
                ],
              ),
            ),
          );
        }),

        // Explanation & next button
        if (answered) ...[
          const SizedBox(height: 8),
          RoundedCard(
            color: isCorrect ? AppColors.successSurface : AppColors.primarySurface,
            borderColor: isCorrect ? AppColors.success : AppColors.primaryLight,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isCorrect
                          ? Icons.check_circle_rounded
                          : Icons.info_outline_rounded,
                      size: 18,
                      color: isCorrect ? AppColors.success : AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isCorrect
                          ? 'Correct! • ${question.articleRef}'
                          : 'Good try! • ${question.articleRef}',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: isCorrect
                            ? AppColors.success
                            : AppColors.primaryDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  question.explanation,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _nextQuestion,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: Icon(
              _currentIndex + 1 >= total
                  ? Icons.emoji_events_outlined
                  : Icons.arrow_forward_rounded,
              size: 18,
            ),
            label: Text(
              _currentIndex + 1 >= total ? 'View Results' : 'Next Question',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResults(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = QuizData.questions.length;
    final correct = _score;
    final wrong = total - _score;
    final percent = ((correct / total) * 100).round();

    final String message;
    if (percent >= 80) {
      message = 'Excellent! You know your constitutional rights well.';
    } else if (percent >= 50) {
      message = 'Great job! Review a few articles to score even higher.';
    } else {
      message = 'Nice start! Explore the learning pages and try again.';
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: RoundedCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.emoji_events_outlined,
                  size: 36,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              Text('Quiz Results', style: textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                message,
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Percentage ring / bar summary
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: correct / total,
                  minHeight: 10,
                  backgroundColor: AppColors.border,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 18),

              // 2x2 Results stats grid
              Row(
                children: [
                  Expanded(
                    child: _ResultStatCard(
                      label: 'Total Score',
                      value: '$correct / $total',
                      icon: Icons.stars_rounded,
                      color: AppColors.primary,
                      background: AppColors.primarySurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ResultStatCard(
                      label: 'Percentage',
                      value: '$percent%',
                      icon: Icons.percent_rounded,
                      color: AppColors.primaryDark,
                      background: AppColors.primarySurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _ResultStatCard(
                      label: 'Correct',
                      value: '$correct',
                      icon: Icons.check_circle_rounded,
                      color: AppColors.success,
                      background: AppColors.successSurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ResultStatCard(
                      label: 'Wrong',
                      value: '$wrong',
                      icon: Icons.cancel_rounded,
                      color: _errorColor,
                      background: _errorSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _restartQuiz,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Retake Quiz'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  const _ResultStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.background,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
