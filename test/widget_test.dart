import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_library/main.dart';

void main() {
  testWidgets('home shows the greeting', (tester) async {
    await tester.pumpWidget(const UiLibraryApp());
    expect(find.text('What do you want to build?'), findsOneWidget);
  });

  testWidgets('phone opens the detail with tabs', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const UiLibraryApp());
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Components'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pill button'));
    await tester.pumpAndSettle();
    expect(find.text('Code'), findsOneWidget);
    expect(find.text('Tips'), findsOneWidget);
    expect(find.byTooltip('Copy code'), findsOneWidget);
  });

  testWidgets('tablet shows the detail side by side', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const UiLibraryApp());
    await tester.tap(find.byTooltip('Components'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pill button'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Copy code'), findsOneWidget);
    expect(find.text('Code'), findsNothing);
  });
}
