class QuizQuestion {
  const QuizQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.articleRef,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String articleRef;
}

abstract final class QuizData {
  static const List<QuizQuestion> questions = [
    QuizQuestion(
      category: 'Fundamental Rights',
      question: 'Which Article guarantees equality before the law?',
      options: ['Article 14', 'Article 19', 'Article 23', 'Article 29'],
      correctIndex: 0,
      explanation:
          'Article 14 ensures every person is equal before the law and '
          'receives equal protection of the laws.',
      articleRef: 'Article 14',
    ),
    QuizQuestion(
      category: 'Fundamental Rights',
      question: 'Which Article completely abolishes untouchability?',
      options: ['Article 15', 'Article 16', 'Article 17', 'Article 18'],
      correctIndex: 2,
      explanation:
          'Article 17 bans untouchability in any form and makes its practice '
          'a punishable offence.',
      articleRef: 'Article 17',
    ),
    QuizQuestion(
      category: 'Articles',
      question: 'Which Article makes free education a right for ages 6–14?',
      options: ['Article 19', 'Article 21A', 'Article 24', 'Article 28'],
      correctIndex: 1,
      explanation:
          'Article 21A, added by the 86th Amendment Act (2002), guarantees '
          'free and compulsory elementary education for children aged 6–14.',
      articleRef: 'Article 21A',
    ),
    QuizQuestion(
      category: 'Fundamental Rights',
      question:
          'Within how many hours must an arrested person be brought before a magistrate?',
      options: ['12 hours', '24 hours', '48 hours', '72 hours'],
      correctIndex: 1,
      explanation:
          'Under Article 22, an arrested person must be produced before the '
          'nearest magistrate within 24 hours (excluding travel time).',
      articleRef: 'Article 22',
    ),
    QuizQuestion(
      category: 'Fundamental Rights',
      question:
          'Which Article prohibits employing children below 14 in hazardous work?',
      options: ['Article 21', 'Article 23', 'Article 24', 'Article 25'],
      correctIndex: 2,
      explanation:
          'Article 24 forbids hiring children under 14 years of age in '
          'factories, mines, or any hazardous occupations.',
      articleRef: 'Article 24',
    ),
    QuizQuestion(
      category: 'Articles',
      question: 'What does Article 27 protect citizens from?',
      options: [
        'Double punishment',
        'Forced taxes for promoting a religion',
        'Human trafficking',
        'Unfair titles',
      ],
      correctIndex: 1,
      explanation:
          'Article 27 states no one can be forced to pay taxes meant '
          'specifically for promoting or maintaining any religion.',
      articleRef: 'Article 27',
    ),
    QuizQuestion(
      category: 'Fundamental Rights',
      question:
          'Which Article allows minorities to establish and manage educational institutions?',
      options: ['Article 26', 'Article 28', 'Article 29', 'Article 30'],
      correctIndex: 3,
      explanation:
          'Article 30 grants religious and linguistic minorities the right to '
          'establish and administer their own educational institutions.',
      articleRef: 'Article 30',
    ),
    QuizQuestion(
      category: 'Articles',
      question:
          'Which writ literally means "produce the body" to stop unlawful detention?',
      options: ['Mandamus', 'Habeas Corpus', 'Certiorari', 'Quo Warranto'],
      correctIndex: 1,
      explanation:
          'Habeas Corpus requires authorities to bring a detained person '
          'before the court to prove the detention is lawful.',
      articleRef: 'Article 32',
    ),
    QuizQuestion(
      category: 'Fundamental Duties',
      question: 'Under which Article are the 11 Fundamental Duties listed?',
      options: ['Article 32', 'Article 44', 'Article 51A', 'Article 226'],
      correctIndex: 2,
      explanation:
          'All 11 Fundamental Duties for Indian citizens are listed under '
          'Article 51A in Part IV-A of the Constitution.',
      articleRef: 'Article 51A',
    ),
    QuizQuestion(
      category: 'Fundamental Duties',
      question: 'Which of the following is a Fundamental Duty under 51A(g)?',
      options: [
        'Paying a religious tax',
        'Protecting the natural environment',
        'Forming a political party',
        'Using aristocratic titles',
      ],
      correctIndex: 1,
      explanation:
          'Article 51A(g) makes it a duty of every citizen to protect forests, '
          'lakes, rivers, and wildlife and show compassion to living creatures.',
      articleRef: 'Article 51A(g)',
    ),
  ];
}
