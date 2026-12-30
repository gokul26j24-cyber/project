import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';
import 'package:freedia/core/constants/app_constants.dart';
import 'package:freedia/shared/widgets/freedia_logo.dart';

void main() {
  testWidgets(
    'App flow: SplashScreen -> WelcomeScreen -> HomeScreen (Get Started)',
    (WidgetTester tester) async {
      await tester.pumpWidget(const FreediaApp());

      // Splash content is visible immediately
      expect(find.byType(FreediaLogo), findsOneWidget);
      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text(AppConstants.tagline), findsOneWidget);

      // Advance past the splash timer to WelcomeScreen
      await tester.pump(const Duration(milliseconds: 2500));
      await tester.pumpAndSettle();

      // WelcomeScreen content and buttons are visible
      expect(find.text('Understand Your Rights'), findsOneWidget);
      expect(find.text('Practical Guidance'), findsOneWidget);
      expect(find.text('Private & Accessible'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Login as Guest'), findsOneWidget);

      // Tap Get Started to open HomeScreen
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Freedia'), findsOneWidget);
      expect(find.text('Quick Actions'), findsOneWidget);
    },
  );

  testWidgets('WelcomeScreen Login as Guest opens HomeScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Freedia'), findsOneWidget);
    expect(find.text('Continuing as Guest'), findsOneWidget);
  });
}
