import 'package:flutter_test/flutter_test.dart';
import 'package:diplom_project/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const EcoTrackerApp());
    expect(find.byType(EcoTrackerApp), findsOneWidget);
  });
}