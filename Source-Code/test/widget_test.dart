import 'package:flutter_test/flutter_test.dart';
import 'package:ecokids_challenge/app/app.dart';

void main() {
  testWidgets('EcoKidsApp renders bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const EcoKidsApp());

    expect(find.text('EcoKids Challenge'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Challenges'), findsOneWidget);
    expect(find.text('Badges'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
  });
}
