import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';
import 'package:freedia/core/constants/app_constants.dart';
import 'package:freedia/shared/widgets/freedia_logo.dart';

void main() {
  testWidgets('SplashScreen shows logo, name, tagline, then opens HomeScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreediaApp());

    // Splash content is visible immediately
    expect(find.byType(FreediaLogo), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.tagline), findsOneWidget);

    // Advance past the splash timer and settle route transition
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    // HomeScreen is now displayed
    expect(find.text('Welcome to Freedia'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);

    // Tab switching works
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(
      find.text('Discover new content, tools, and featured updates.'),
      findsOneWidget,
    );
  });
}
