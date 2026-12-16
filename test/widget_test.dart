import 'package:agentic_dev/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('counter increments by two when the button is tapped', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AgenticDevApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);
    expect(find.text('2'), findsNothing);
    expect(find.text('Agentic Dev2'), findsOneWidget);

    await tester.tap(find.byTooltip('Increment'));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('2'), findsOneWidget);
  });
}
