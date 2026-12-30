import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';
import 'package:freedia/core/constants/app_constants.dart';
import 'package:freedia/core/services/bookmark_service.dart';
import 'package:freedia/features/articles/presentation/screens/constitutional_articles_screen.dart';
import 'package:freedia/features/daily_learning/presentation/screens/daily_learning_screen.dart';
import 'package:freedia/features/duties/presentation/screens/fundamental_duties_screen.dart';
import 'package:freedia/features/quiz/data/quiz_data.dart';
import 'package:freedia/features/quiz/presentation/screens/quiz_screen.dart';
import 'package:freedia/features/rights/presentation/screens/constitutional_remedies_screen.dart';
import 'package:freedia/features/rights/presentation/screens/cultural_educational_screen.dart';
import 'package:freedia/features/rights/presentation/screens/fundamental_rights_dashboard.dart';
import 'package:freedia/features/rights/presentation/screens/right_against_exploitation_screen.dart';
import 'package:freedia/features/rights/presentation/screens/right_to_equality_screen.dart';
import 'package:freedia/features/rights/presentation/screens/right_to_freedom_screen.dart';
import 'package:freedia/features/rights/presentation/screens/right_to_religion_screen.dart';
import 'package:freedia/features/saved/presentation/screens/saved_items_screen.dart';
import 'package:freedia/features/search/presentation/screens/global_search_screen.dart';
import 'package:freedia/shared/widgets/freedia_logo.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'App flow: SplashScreen -> WelcomeScreen -> HomeScreen (Get Started)',
    (WidgetTester tester) async {
      await tester.pumpWidget(const FreediaApp());

      expect(find.byType(FreediaLogo), findsOneWidget);
      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text(AppConstants.tagline), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 2500));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Freedia'), findsOneWidget);
      expect(find.text('Daily Fact'), findsOneWidget);
      expect(find.text('Fundamental Rights'), findsOneWidget);
      expect(find.text('Available offline'), findsOneWidget);
      expect(
        find.text('Rights, duties, and articles are included in the app.'),
        findsOneWidget,
      );
      expect(find.text('Quick Navigation'), findsOneWidget);
    },
  );

  testWidgets('Fundamental Rights Dashboard shows all six rights', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: FundamentalRightsDashboard()),
    );

    expect(find.text('6 Fundamental Rights'), findsOneWidget);
    expect(find.text('Right to Equality'), findsOneWidget);
    expect(find.text('Right to Freedom'), findsOneWidget);
    expect(find.text('Right Against Exploitation'), findsOneWidget);
  });

  testWidgets(
    'RightToEqualityScreen shows Articles 14-18 and everyday situations',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightToEqualityScreen()),
      );

      expect(find.text('Articles 14–18'), findsOneWidget);
      expect(find.text('Equality Before Law'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('In Everyday Life'),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('In Everyday Life'), findsOneWidget);
    },
  );

  testWidgets(
    'RightToFreedomScreen shows Articles 19-22',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightToFreedomScreen()),
      );

      expect(find.text('Articles 19–22'), findsOneWidget);
      expect(find.text('Six Fundamental Freedoms'), findsOneWidget);
    },
  );

  testWidgets(
    'RightAgainstExploitationScreen shows Articles 23-24',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightAgainstExploitationScreen()),
      );

      expect(find.text('Articles 23–24'), findsOneWidget);
      expect(
        find.text('Ban on Human Trafficking & Forced Labour'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'RightToReligionScreen shows Articles 25-28',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightToReligionScreen()),
      );

      expect(find.text('Articles 25–28'), findsOneWidget);
      expect(find.text('Freedom of Conscience & Practice'), findsOneWidget);
    },
  );

  testWidgets(
    'CulturalEducationalScreen shows Articles 29-30',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: CulturalEducationalScreen()),
      );

      expect(find.text('Articles 29–30'), findsOneWidget);
      expect(
        find.text('Protection of Language, Script & Culture'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'ConstitutionalRemediesScreen shows Article 32 and writs',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ConstitutionalRemediesScreen()),
      );

      expect(find.text('Article 32'), findsWidgets);

      await tester.scrollUntilVisible(
        find.text('5 Constitutional Writs'),
        300,
      );
      expect(find.text('5 Constitutional Writs'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Quo Warranto'), 300);
      expect(find.text('Quo Warranto'), findsOneWidget);
    },
  );

  testWidgets(
    'FundamentalDutiesScreen shows all 11 duties under Article 51A',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: FundamentalDutiesScreen()),
      );

      expect(find.text('11 Fundamental Duties'), findsOneWidget);
      expect(find.text('51A(a)'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('51A(k)'), 300);
      expect(find.text('51A(k)'), findsOneWidget);
    },
  );

  testWidgets(
    'ConstitutionalArticlesScreen searches and filters Articles 12-35',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ConstitutionalArticlesScreen()),
      );

      expect(find.text('Articles 12–35'), findsOneWidget);
      expect(find.text('25 articles found'), findsOneWidget);
      expect(find.text('Art. 12'), findsOneWidget);

      // Search by keyword
      await tester.enterText(find.byType(TextField), 'child labour');
      await tester.pump();
      expect(find.text('1 article found'), findsOneWidget);
      expect(find.text('Art. 24'), findsOneWidget);
      expect(find.text('Art. 12'), findsNothing);
    },
  );

  testWidgets(
    'GlobalSearchScreen searches rights, duties, articles, and definitions',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: GlobalSearchScreen()),
      );

      expect(find.text('Search Freedia'), findsOneWidget);
      expect(find.text('Popular searches'), findsOneWidget);

      // Search for a constitutional writ (Definition)
      await tester.enterText(find.byType(TextField), 'Habeas Corpus');
      await tester.pump();
      expect(find.textContaining('Habeas Corpus'), findsWidgets);

      // Search for a Fundamental Duty
      await tester.enterText(find.byType(TextField), '51A(g)');
      await tester.pump();
      expect(find.text('Protect the Natural Environment'), findsOneWidget);

      // Filter by Article only
      await tester.enterText(find.byType(TextField), 'Equality');
      await tester.pump();
      await tester.tap(find.text('Article').first);
      await tester.pump();
      expect(find.text('Equality Before Law'), findsOneWidget);
    },
  );

  testWidgets(
    'DailyLearningScreen displays daily concept and marks as learned',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: DailyLearningScreen(date: DateTime(2026, 12, 30)),
        ),
      );

      expect(find.text('Daily Learning'), findsOneWidget);
      expect(find.textContaining('Today • 30 Dec 2026'), findsOneWidget);
      expect(find.text('Mark as Learned'), findsOneWidget);

      await tester.tap(find.text('Mark as Learned'));
      await tester.pump();
      expect(find.text('Learned'), findsOneWidget);
    },
  );

  testWidgets(
    'QuizScreen accepts answers, shows explanation, and advances',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: QuizScreen()),
      );

      expect(find.text('Question 1 of 10'), findsOneWidget);
      expect(find.text('Score: 0'), findsOneWidget);

      await tester.tap(find.text('Article 14'));
      await tester.pump();

      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.textContaining('Correct!'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Next Question'),
        200,
      );
      await tester.tap(find.text('Next Question'));
      await tester.pump();

      expect(find.text('Question 2 of 10'), findsOneWidget);
    },
  );

  testWidgets(
    'QuizScreen results show total score, correct, wrong, and percentage',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: QuizScreen()),
      );

      for (int i = 0; i < QuizData.questions.length; i++) {
        final q = QuizData.questions[i];
        // Answer first 8 right, last 2 wrong
        final tapIndex = i < 8 ? q.correctIndex : (q.correctIndex + 1) % 4;
        await tester.tap(find.text(q.options[tapIndex]));
        await tester.pump();

        final nextLabel =
            i + 1 >= QuizData.questions.length ? 'View Results' : 'Next Question';
        await tester.scrollUntilVisible(find.text(nextLabel), 200);
        await tester.tap(find.text(nextLabel));
        await tester.pump();
      }

      expect(find.text('Quiz Results'), findsOneWidget);
      expect(find.text('Total Score'), findsOneWidget);
      expect(find.text('8 / 10'), findsOneWidget);
      expect(find.text('Correct'), findsOneWidget);
      expect(find.text('8'), findsOneWidget);
      expect(find.text('Wrong'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('Percentage'), findsOneWidget);
      expect(find.text('80%'), findsOneWidget);
    },
  );

  testWidgets(
    'BookmarkService saves, displays, and removes items in SavedItemsScreen',
    (WidgetTester tester) async {
      BookmarkService.instance.clearAll();

      await tester.pumpWidget(
        const MaterialApp(home: SavedItemsScreen()),
      );

      expect(find.text('No saved items yet'), findsOneWidget);

      BookmarkService.instance.toggle(
        const SavedItem(
          id: 'article_Art. 14',
          type: SavedItemType.article,
          title: 'Equality Before Law',
          badge: 'Art. 14',
          summary: 'Every person is equal before the law.',
          route: '/articles',
          icon: Icons.balance_rounded,
        ),
      );
      await tester.pump();

      expect(find.text('Equality Before Law'), findsOneWidget);
      expect(find.text('Art. 14'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.bookmark_remove_outlined));
      await tester.pump();

      expect(find.text('No saved items yet'), findsOneWidget);
    },
  );
}
