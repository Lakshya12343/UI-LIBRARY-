import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_library/main.dart';
import 'package:ui_library/saved.dart';
import 'package:ui_library/settings.dart';

class FakeThemeStore implements ThemeStore {
  ThemeMode mode = ThemeMode.dark;

  @override
  Future<ThemeMode> load() async => mode;

  @override
  Future<void> save(ThemeMode value) async => mode = value;
}

class FakeStore implements SavedStore {
  Set<String> names = {};

  @override
  Future<Set<String>> load() async => {...names};

  @override
  Future<void> save(Set<String> value) async => names = {...value};
}

Future<void> pumpApp(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const UiLibraryApp());
}

Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home shows the greeting', (tester) async {
    await tester.pumpWidget(const UiLibraryApp());
    expect(find.text('What do you want to build?'), findsOneWidget);
  });

  testWidgets('phone opens the detail with tabs', (tester) async {
    await pumpApp(tester, const Size(400, 800));
    await tapAndSettle(tester, find.byTooltip('Open navigation menu'));
    await tapAndSettle(tester, find.text('Components'));
    await tapAndSettle(tester, find.text('Pill button'));
    expect(find.text('Code'), findsOneWidget);
    expect(find.text('Tips'), findsOneWidget);
    expect(find.byTooltip('Copy code'), findsOneWidget);
  });

  testWidgets('tablet opens each component side by side', (tester) async {
    await pumpApp(tester, const Size(1280, 800));
    await tapAndSettle(tester, find.byTooltip('Components'));
    await tapAndSettle(tester, find.text('Pill button'));
    expect(find.byTooltip('Copy code'), findsOneWidget);
    expect(find.text('Code'), findsNothing);
    await tapAndSettle(tester, find.text('Input card'));
    expect(find.byTooltip('Send'), findsOneWidget);
    await tapAndSettle(tester, find.text('Filter chip'));
    await tapAndSettle(tester, find.byType(FilterChip));
    expect(tester.widget<FilterChip>(find.byType(FilterChip)).selected, isTrue);
  });

  testWidgets('search filters the component list', (tester) async {
    await pumpApp(tester, const Size(1280, 800));
    await tapAndSettle(tester, find.byTooltip('Components'));
    final field = find.byKey(const Key('component-search'));
    await tester.enterText(field, 'CHIP');
    await tester.pump();
    expect(find.text('Filter chip'), findsOneWidget);
    expect(find.text('Pill button'), findsNothing);
    await tester.enterText(field, 'zzz');
    await tester.pump();
    expect(find.text('No matches.'), findsOneWidget);
  });

  testWidgets('bookmarks show under Saved after a restart', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = FakeStore();

    await tester.pumpWidget(UiLibraryApp(store: store));
    await tapAndSettle(tester, find.byTooltip('Components'));
    await tapAndSettle(tester, find.text('Pill button'));
    await tapAndSettle(tester, find.byTooltip('Save'));
    expect(store.names, {'Pill button'});

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(UiLibraryApp(store: store));
    await tapAndSettle(tester, find.byTooltip('Saved'));
    expect(find.text('Pill button'), findsOneWidget);
    expect(find.text('Input card'), findsNothing);

    await tapAndSettle(tester, find.text('Pill button'));
    await tapAndSettle(tester, find.byTooltip('Remove from saved'));
    expect(find.text('Nothing saved yet.'), findsOneWidget);
    expect(store.names, isEmpty);
  });

  testWidgets('the home box opens Components with the text', (tester) async {
    await pumpApp(tester, const Size(1280, 800));
    expect(find.byTooltip('Search'), findsNothing);
    await tester.enterText(
        find.byKey(const Key('home-search')), 'send a message');
    await tapAndSettle(tester, find.byTooltip('Find'));
    expect(find.text('send a message'), findsOneWidget);
    expect(find.text('Input card'), findsOneWidget);
    expect(find.text('Pill button'), findsNothing);
  });

  testWidgets('the keyboard search key works on a phone', (tester) async {
    await pumpApp(tester, const Size(400, 800));
    await tester.enterText(find.byKey(const Key('home-search')), 'toggle');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Filter chip'), findsOneWidget);
    expect(find.text('Input card'), findsNothing);
  });

  testWidgets('animations have their own list and are searchable',
      (tester) async {
    await pumpApp(tester, const Size(1280, 800));
    await tapAndSettle(tester, find.byTooltip('Components'));
    expect(find.text('Press scale'), findsNothing);
    await tester.enterText(
        find.byKey(const Key('component-search')), 'loading');
    await tester.pump();
    expect(find.text('Thinking asterisk'), findsOneWidget);

    await tapAndSettle(tester, find.byTooltip('Animations'));
    expect(find.text('Pill button'), findsNothing);

    // The asterisk loops, so pumpAndSettle would never finish here.
    await tester.tap(find.text('Thinking asterisk'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byTooltip('Copy code'), findsOneWidget);
    await tapAndSettle(tester, find.text('Fade-up entrance'));
    expect(find.text('Ship'), findsOneWidget);
    await tapAndSettle(tester, find.text('Press scale'));
    expect(find.text('Hold me'), findsOneWidget);
  });

  testWidgets('the asterisk stays still with reduced motion', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pumpApp(tester, const Size(1280, 800));
    await tapAndSettle(tester, find.byTooltip('Animations'));
    await tapAndSettle(tester, find.text('Thinking asterisk'));
    expect(find.byTooltip('Copy code'), findsOneWidget);
  });

  testWidgets('the theme choice survives a restart', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = FakeThemeStore();
    ThemeMode? shown() =>
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode;

    await tester.pumpWidget(UiLibraryApp(themeStore: store));
    await tester.pumpAndSettle();
    expect(shown(), ThemeMode.dark);
    await tapAndSettle(tester, find.byTooltip('Settings'));
    await tapAndSettle(tester, find.text('Light'));
    expect(shown(), ThemeMode.light);
    expect(store.mode, ThemeMode.light);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(UiLibraryApp(themeStore: store));
    await tester.pumpAndSettle();
    expect(shown(), ThemeMode.light);
  });

  testWidgets('the phone drawer opens Settings', (tester) async {
    await pumpApp(tester, const Size(400, 800));
    await tapAndSettle(tester, find.byTooltip('Open navigation menu'));
    await tapAndSettle(tester, find.text('Settings'));
    expect(find.text('System'), findsOneWidget);
  });

  Future<void> findWith(WidgetTester tester, String filter, String text) async {
    await pumpApp(tester, const Size(1280, 800));
    await tapAndSettle(tester, find.byTooltip('Filter'));
    await tapAndSettle(tester, find.text(filter).last);
    await tester.enterText(find.byKey(const Key('home-search')), text);
    await tapAndSettle(tester, find.byTooltip('Find'));
  }

  testWidgets('the All filter lists everything', (tester) async {
    await findWith(tester, 'All', '');
    expect(find.text('Pill button'), findsOneWidget);
    expect(find.text('Press scale'), findsOneWidget);
  });

  testWidgets('the Components filter leaves out animations', (tester) async {
    await findWith(tester, 'Components', 'press');
    expect(find.text('Pill button'), findsOneWidget);
    expect(find.text('Press scale'), findsNothing);
  });

  testWidgets('the Animations filter opens Animations', (tester) async {
    await findWith(tester, 'Animations', 'press');
    expect(find.text('Press scale'), findsOneWidget);
    expect(find.text('Pill button'), findsNothing);
  });
}
