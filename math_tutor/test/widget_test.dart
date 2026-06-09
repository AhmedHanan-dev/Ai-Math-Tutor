import 'package:flutter_test/flutter_test.dart';
import 'package:math_tutor/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AIMathTutorApp());

    // Verify that the app launches and shows the home screen title
    expect(find.text('AI Math Tutor'), findsOneWidget);

    // Verify that navigation bar items exist
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Solver'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
