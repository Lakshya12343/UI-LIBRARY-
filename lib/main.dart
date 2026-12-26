import 'package:material_ui/material_ui.dart';

import 'saved.dart';
import 'shell.dart';
import 'theme.dart';

void main() => runApp(const UiLibraryApp());

class UiLibraryApp extends StatelessWidget {
  const UiLibraryApp({super.key, this.store = const SavedStore()});

  final SavedStore store;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'UI Library',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeMode.dark,
        home: AppShell(store: store),
      );
}
