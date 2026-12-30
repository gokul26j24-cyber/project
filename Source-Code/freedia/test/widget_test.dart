import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';
import 'package:freedia/core/constants/app_constants.dart';
import 'package:freedia/features/rights/presentation/screens/cultural_educational_screen.dart';
import 'package:freedia/features/rights/presentation/screens/fundamental_rights_dashboard.dart';
import 'package:freedia/features/rights/presentation/screens/right_against_exploitation_screen.dart';
import 'package:freedia/features/rights/presentation/screens/right_to_equality_screen.dart';
import 'package:freedia/features/rights/presentation/screens/right_to_freedom_screen.dart';
import 'package:freedia/features/rights/presentation/screens/right_to_religion_screen.dart';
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
    'RightToEqualityScreen shows Articles 14-18 with definitions and examples',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightToEqualityScreen()),
      );

      expect(find.text('Articles 14–18'), findsOneWidget);
      expect(find.text('Equality Before Law'), findsOneWidget);

      await tester.tap(find.text('Article 17'));
      await tester.pumpAndSettle();

      expect(find.text('Abolition of Untouchability'), findsOneWidget);
      expect(find.text('Equality Before Law'), findsNothing);
    },
  );

  testWidgets(
    'RightToFreedomScreen shows Articles 19-22 with explanations and examples',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightToFreedomScreen()),
      );

      expect(find.text('Articles 19–22'), findsOneWidget);
      expect(find.text('Six Fundamental Freedoms'), findsOneWidget);

      await tester.tap(find.text('Article 22'));
      await tester.pumpAndSettle();

      expect(find.text('Protection Against Arbitrary Arrest'), findsOneWidget);
      expect(find.text('Six Fundamental Freedoms'), findsNothing);
    },
  );

  testWidgets(
    'RightAgainstExploitationScreen shows Articles 23-24 and examples',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightAgainstExploitationScreen()),
      );

      expect(find.text('Articles 23–24'), findsOneWidget);
      expect(
        find.text('Ban on Human Trafficking & Forced Labour'),
        findsOneWidget,
      );

      await tester.tap(find.text('Article 24'));
      await tester.pumpAndSettle();

      expect(find.text('Prohibition of Child Labour'), findsOneWidget);
      expect(
        find.text('Ban on Human Trafficking & Forced Labour'),
        findsNothing,
      );
    },
  );

  testWidgets(
    'RightToReligionScreen shows Articles 25-28 and chip filtering',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RightToReligionScreen()),
      );

      expect(find.text('Articles 25–28'), findsOneWidget);
      expect(find.text('Freedom of Conscience & Practice'), findsOneWidget);

      await tester.tap(find.text('Article 27'));
      await tester.pumpAndSettle();

      expect(find.text('No Forced Tax for Religion'), findsOneWidget);
      expect(find.text('Freedom of Conscience & Practice'), findsNothing);
    },
  );

  testWidgets(
    'CulturalEducationalScreen shows Articles 29-30 and chip filtering',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: CulturalEducationalScreen()),
      );

      expect(find.text('Articles 29–30'), findsOneWidget);
      expect(
        find.text('Protection of Language, Script & Culture'),
        findsOneWidget,
      );

      await tester.tap(find.text('Article 30'));
      await tester.pumpAndSettle();

      expect(find.text('Rights of Minorities for Education'), findsOneWidget);
      expect(
        find.text('Protection of Language, Script & Culture'),
        findsNothing,
      );
    },
  );
}
