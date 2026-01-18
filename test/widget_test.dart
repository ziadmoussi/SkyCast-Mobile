import 'package:flutter_test/flutter_test.dart';
import 'package:prjt_fnl/main.dart';

void main() {
  testWidgets('Initial smoke test - App Loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title is present
    expect(find.text('Météo App'), findsOneWidget);
    
    // Verify that the search instruction is present
    expect(find.text('Recherchez une ville pour voir la météo'), findsOneWidget);
  });
}
