import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'saved.dart';
import 'settings.dart';
import 'shell.dart';
import 'theme.dart';

void main() => runApp(const UiLibraryApp());

class UiLibraryApp extends StatefulWidget {
  const UiLibraryApp({
    super.key,
    this.store = const SavedStore(),
    this.themeStore = const ThemeStore(),
  });

  final SavedStore store;
  final ThemeStore themeStore;

  @override
  State<UiLibraryApp> createState() => _UiLibraryAppState();
}

class _UiLibraryAppState extends State<UiLibraryApp> {
  late final ThemeSetting theme = ThemeSetting(widget.themeStore);

  @override
  void initState() {
    super.initState();
    theme.load();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: theme,
        builder: (context, mode, _) => MaterialApp(
          title: 'UI Library',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: mode,
          // Keeps the status bar icons readable on both canvases.
          builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
            value: overlayFor(Theme.of(context).brightness),
            child: child!,
          ),
          home: AppShell(store: widget.store, theme: theme),
        ),
      );
}
