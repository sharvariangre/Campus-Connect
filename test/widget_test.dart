import 'package:flutter_test/flutter_test.dart';
import 'package:c_c/main.dart';

void main() {
  testWidgets('App launches without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const CampusConnectApp());
    expect(find.text('Campus Connect'), findsWidgets);
  });
}
