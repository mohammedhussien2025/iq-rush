
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mind_quest/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('IQ Rush home screen loads', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const IQRushApp());
    await tester.pumpAndSettle();

    expect(find.text('IQ RUSH'), findsOneWidget);
    expect(find.text('Challenge Your Mind?'), findsOneWidget);
  });
}
