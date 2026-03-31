import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

final savedProvider = StateNotifierProvider<SavedNotifier, Set<int>>((ref) {
  return SavedNotifier()..load();
});

class SavedNotifier extends StateNotifier<Set<int>> {
  SavedNotifier() : super({});

  static const _key = 'saved_opportunities';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_key) ?? [];
    state = ids.map(int.parse).toSet();
  }

  Future<void> toggle(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final updated = {...state};
    if (updated.contains(id)) {
      updated.remove(id);
    } else {
      updated.add(id);
    }
    state = updated;
    await prefs.setStringList(_key, updated.map((e) => e.toString()).toList());
  }
}
