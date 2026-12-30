import 'package:flutter_test/flutter_test.dart';
import 'package:warrantybox/app.dart';

void main() {
  testWidgets('shows the splash screen on launch', (WidgetTester tester) async {
    await tester.pumpWidget(const WarrantyBoxApp());

    expect(find.text('Warranty Box'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
