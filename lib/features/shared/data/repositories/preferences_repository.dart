import 'package:shared_preferences/shared_preferences.dart';

/// The only place that touches shared_preferences.
class PreferencesRepository {
  PreferencesRepository({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const String _bookmarksKey = 'bookmarked_spot_ids';
  static const String _gridViewKey = 'is_grid_view';

  final SharedPreferencesAsync _preferences;

  Future<List<String>> getBookmarkedIds() async =>
      await _preferences.getStringList(_bookmarksKey) ?? const [];

  Future<void> saveBookmarkedIds(List<String> ids) =>
      _preferences.setStringList(_bookmarksKey, ids);

  Future<bool> isGridView() async =>
      await _preferences.getBool(_gridViewKey) ?? false;

  Future<void> saveIsGridView(bool isGrid) =>
      _preferences.setBool(_gridViewKey, isGrid);
}
