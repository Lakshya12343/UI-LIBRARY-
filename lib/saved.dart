import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedStore {
  const SavedStore();

  static const _key = 'saved_components';

  Future<Set<String>> load() async {
    try {
      final names = await SharedPreferencesAsync().getStringList(_key);
      return {...?names};
    } catch (error) {
      debugPrint('Could not load saved components: $error');
      return {};
    }
  }

  Future<void> save(Set<String> names) =>
      SharedPreferencesAsync().setStringList(_key, names.toList());
}

class SavedList extends ChangeNotifier {
  SavedList(this.store);

  final SavedStore store;
  Set<String> names = {};

  late final Future<void> ready = _load();

  Future<void> _load() async {
    names = await store.load();
    notifyListeners();
  }

  Future<void> toggle(String name) async {
    await ready;
    names = names.contains(name)
        ? names.difference({name})
        : {...names, name};
    notifyListeners();
    await store.save(names);
  }
}
