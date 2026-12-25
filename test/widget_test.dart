import 'package:flutter_test/flutter_test.dart';
import 'package:ui_library/main.dart';

void main() {
  testWidgets('home shows the greeting', (tester) async {
    await tester.pumpWidget(const UiLibraryApp());
    expect(find.text('What do you want to build?'), findsOneWidget);
  });
}
