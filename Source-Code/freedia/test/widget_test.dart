import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';
import 'package:freedia/core/constants/app_constants.dart';
import 'package:freedia/features/rights/presentation/screens/fundamental_rights_dashboard.dart';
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

      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Login as Guest'), findsOneWidget);

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Freedia'), findsOneWidget);
      expect(find.text('Daily Fact'), findsOneWidget);
      expect(find.text('Fundamental Rights'), findsOneWidget);
      expect(find.text('Quick Navigation'), findsOneWidget);

      await tester.tap(find.text('Next Fact'));
      await tester.pump();
      expect(find.text('Freedom of Speech & Expression'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Religion');
      await tester.pump();
      expect(find.text('Freedom of Religion'), findsOneWidget);
      expect(find.text('Right to Equality'), findsNothing);
    },
  );

  testWidgets('Fundamental Rights Dashboard shows all six rights and details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: FundamentalRightsDashboard()),
    );

    expect(find.text('6 Fundamental Rights'), findsOneWidget);
    expect(find.text('Right to Equality'), findsOneWidget);
    expect(find.text('Right to Freedom'), findsOneWidget);
    expect(find.text('Right Against Exploitation'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Right to Constitutional Remedies'),
      300,
    );
    expect(find.text('Right to Freedom of Religion'), findsOneWidget);
    expect(find.text('Cultural & Educational Rights'), findsOneWidget);
    expect(find.text('Right to Constitutional Remedies'), findsOneWidget);

    await tester.tap(find.text('Right to Constitutional Remedies'));
    await tester.pumpAndSettle();

    expect(find.text('Key Protections'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);
  });
}
