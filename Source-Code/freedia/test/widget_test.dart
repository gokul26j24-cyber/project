import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app/app.dart';

void main() {
  testWidgets('HomeScreen renders welcome message', (WidgetTester tester) async {
    await tester.pumpWidget(const FreediaApp());

    expect(find.text('Freedia'), findsOneWidget);
    expect(find.text('Welcome to Freedia'), findsOneWidget);
    expect(find.text('Your Flutter Android project is ready.'), findsOneWidget);
  });
}
