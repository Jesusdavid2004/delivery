import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:delive_ry/main.dart';

void main() {
  setUpAll(() async {
    await dotenv.load(fileName: '.env');
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DeliveryApp());
    expect(find.byType(DeliveryApp), findsOneWidget);
  });
}