import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth.dart';
import 'theme.dart';

class ThemeStore {
  const ThemeStore();

  static const _key = 'theme_mode';

  Future<ThemeMode> load() async {
    try {
      final name = await SharedPreferencesAsync().getString(_key);
      return ThemeMode.values.asNameMap()[name] ?? ThemeMode.dark;
    } catch (error) {
      debugPrint('Could not load the theme: $error');
      return ThemeMode.dark;
    }
  }

  Future<void> save(ThemeMode mode) =>
      SharedPreferencesAsync().setString(_key, mode.name);
}

class ThemeSetting extends ValueNotifier<ThemeMode> {
  ThemeSetting(this.store) : super(ThemeMode.dark);

  final ThemeStore store;
  bool _chosen = false;

  Future<void> load() async {
    final mode = await store.load();
    // A choice made while loading wins over the stored one.
    if (!_chosen) value = mode;
  }

  Future<void> choose(ThemeMode mode) async {
    _chosen = true;
    value = mode;
    await store.save(mode);
  }
}

const _options = [
  (ThemeMode.dark, 'Dark'),
  (ThemeMode.light, 'Light'),
  (ThemeMode.system, 'System'),
];

Future<void> showSettings(BuildContext context, ThemeSetting theme) =>
    showDialog<void>(
      context: context,
      builder: (context) => ValueListenableBuilder(
        valueListenable: theme,
        builder: (context, mode, _) => SimpleDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: Text('Settings', style: workSans(18, 600)),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text('Theme', style: workSans(13, 500)),
            ),
            for (final (option, label) in _options)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                title: Text(label, style: workSans(15)),
                selected: mode == option,
                trailing: mode == option ? const Icon(Icons.check) : null,
                onTap: () => theme.choose(option),
              ),
            if (AuthScope.of(context).email case final email?)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                leading: const Icon(Icons.logout),
                title: Text('Sign out', style: workSans(15)),
                subtitle: Text(email, style: workSans(13)),
                onTap: () async {
                  final auth = AuthScope.of(context);
                  final navigator = Navigator.of(context);
                  try {
                    await auth.signOut();
                  } catch (error) {
                    debugPrint('Sign out failed: $error');
                  }
                  navigator.popUntil((route) => route.isFirst);
                },
              ),
          ],
        ),
      ),
    );
