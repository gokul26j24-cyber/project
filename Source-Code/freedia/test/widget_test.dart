import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';

void main() {
  testWidgets('HomeScreen renders modern UI and switches tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreediaApp());

    expect(find.text('Freedia'), findsOneWidget);
    expect(find.text('Welcome to Freedia'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
    expect(find.text('Discover'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(
      find.text('Discover new content, tools, and featured updates.'),
      findsOneWidget,
    );
  });
}
