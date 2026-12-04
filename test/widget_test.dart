import 'package:flutter_test/flutter_test.dart';
import 'package:lab_5_mobile/main.dart';

void main() {
  testWidgets('SimpleTask app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SimpleTaskApp());

    // Verify that "No tasks here." is shown initially.
    expect(find.text('No tasks here.'), findsOneWidget);
    expect(find.text('SimpleTask'), findsOneWidget);
  });
}
