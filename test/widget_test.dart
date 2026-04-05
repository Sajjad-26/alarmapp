import 'package:flutter_test/flutter_test.dart';
import 'package:alarm_hello_world/main.dart';

void main() {
  testWidgets('App launches without crashing', (WidgetTester tester) async {
    // Verify the app widget builds and renders the title
    await tester.pumpWidget(const AlarmHelloWorldApp());
    await tester.pumpAndSettle();

    // The app bar should show 'ALARM'
    expect(find.text('ALARM'), findsOneWidget);
  });
}
