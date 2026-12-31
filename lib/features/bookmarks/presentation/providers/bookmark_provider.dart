import 'package:flutter/foundation.dart';

import '../../../shared/data/repositories/preferences_repository.dart';

class BookmarkProvider extends ChangeNotifier {
  BookmarkProvider(this._repository);

  final PreferencesRepository _repository;

  /// Newest first.
  List<String> _ids = const [];
  bool _isLoaded = false;

  List<String> get bookmarkedIds => List.unmodifiable(_ids);

  bool isBookmarked(String id) => _ids.contains(id);

  Future<void> load() async {
    try {
      _ids = await _repository.getBookmarkedIds();
    } catch (error) {
      debugPrint('Could not read the bookmarks: $error');
    }
    _isLoaded = true;
    notifyListeners();
  }

  /// Adds the spot as the newest bookmark, or removes it.
  Future<void> toggle(String id) => _update(
    isBookmarked(id)
        ? _ids.where((savedId) => savedId != id).toList()
        : [id, ..._ids],
  );

  /// Undoes a removal by putting [id] back at [index], its old position.
  Future<void> restore(String id, int index) async {
    if (isBookmarked(id)) return;
    await _update([..._ids]..insert(index.clamp(0, _ids.length), id));
  }

  Future<void> _update(List<String> ids) async {
    // Saving before the stored list has been read would overwrite it.
    if (!_isLoaded) return;
    _ids = ids;
    notifyListeners();
    try {
      await _repository.saveBookmarkedIds(ids);
    } catch (error) {
      debugPrint('Could not save the bookmarks: $error');
    }
  }
}
