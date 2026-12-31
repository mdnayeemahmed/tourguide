import 'package:flutter/foundation.dart';

import '../../../shared/data/repositories/preferences_repository.dart';

/// The list/grid choice shared by Home and Bookmark.
class ViewModeProvider extends ChangeNotifier {
  ViewModeProvider(this._repository);

  final PreferencesRepository _repository;

  bool _isGrid = false;

  bool get isGrid => _isGrid;

  Future<void> load() async {
    try {
      _isGrid = await _repository.isGridView();
      notifyListeners();
    } catch (error) {
      debugPrint('Could not read the view mode, using the list: $error');
    }
  }

  Future<void> toggle() async {
    _isGrid = !_isGrid;
    notifyListeners();
    try {
      await _repository.saveIsGridView(_isGrid);
    } catch (error) {
      debugPrint('Could not save the view mode: $error');
    }
  }
}
