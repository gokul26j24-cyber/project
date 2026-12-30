import 'package:material_ui/material_ui.dart';

class QuizScoreRecord {
  const QuizScoreRecord({
    required this.score,
    required this.total,
    required this.completedAt,
  });

  final int score;
  final int total;
  final DateTime completedAt;

  int get percentage => total == 0 ? 0 : ((score / total) * 100).round();
}

class LearningTopic {
  const LearningTopic({
    required this.id,
    required this.title,
    required this.articles,
    required this.route,
    required this.icon,
  });

  final String id;
  final String title;
  final String articles;
  final String route;
  final IconData icon;
}

class UserProgressService extends ChangeNotifier {
  UserProgressService._();

  static final UserProgressService instance = UserProgressService._();

  static const List<LearningTopic> allTopics = [
    LearningTopic(
      id: 'equality',
      title: 'Right to Equality',
      articles: 'Articles 14–18',
      route: '/rights/equality',
      icon: Icons.balance_rounded,
    ),
    LearningTopic(
      id: 'freedom',
      title: 'Right to Freedom',
      articles: 'Articles 19–22',
      route: '/rights/freedom',
      icon: Icons.record_voice_over_outlined,
    ),
    LearningTopic(
      id: 'exploitation',
      title: 'Right Against Exploitation',
      articles: 'Articles 23–24',
      route: '/rights/exploitation',
      icon: Icons.shield_outlined,
    ),
    LearningTopic(
      id: 'religion',
      title: 'Freedom of Religion',
      articles: 'Articles 25–28',
      route: '/rights/religion',
      icon: Icons.volunteer_activism_outlined,
    ),
    LearningTopic(
      id: 'cultural',
      title: 'Cultural & Educational',
      articles: 'Articles 29–30',
      route: '/rights/cultural-educational',
      icon: Icons.school_outlined,
    ),
    LearningTopic(
      id: 'remedies',
      title: 'Constitutional Remedies',
      articles: 'Article 32',
      route: '/rights/remedies',
      icon: Icons.gavel_rounded,
    ),
    LearningTopic(
      id: 'duties',
      title: 'Fundamental Duties',
      articles: 'Article 51A',
      route: '/duties',
      icon: Icons.task_alt_rounded,
    ),
  ];

  String _username = 'Guest Learner';
  final Set<String> _completedTopicIds = {};
  final List<QuizScoreRecord> _quizHistory = [];

  String get username => _username;
  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  List<QuizScoreRecord> get quizHistory => List.unmodifiable(_quizHistory);

  int get completedCount => _completedTopicIds.length;
  int get totalTopics => allTopics.length;
  double get progress =>
      totalTopics == 0 ? 0 : _completedTopicIds.length / totalTopics;
  int get progressPercent => (progress * 100).round();

  int get bestScorePercent {
    if (_quizHistory.isEmpty) return 0;
    return _quizHistory
        .map((r) => r.percentage)
        .reduce((a, b) => a > b ? a : b);
  }

  bool isTopicCompleted(String id) => _completedTopicIds.contains(id);

  void setUsername(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed == _username) return;
    _username = trimmed;
    notifyListeners();
  }

  void markTopicCompleted(String id) {
    if (_completedTopicIds.add(id)) {
      notifyListeners();
    }
  }

  void recordQuizResult(int score, int total) {
    _quizHistory.insert(
      0,
      QuizScoreRecord(
        score: score,
        total: total,
        completedAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void resetForTest() {
    _username = 'Guest Learner';
    _completedTopicIds.clear();
    _quizHistory.clear();
    notifyListeners();
  }
}
