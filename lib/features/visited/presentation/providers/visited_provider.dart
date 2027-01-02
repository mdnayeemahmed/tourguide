import 'package:flutter/foundation.dart';

import '../../../shared/data/repositories/preferences_repository.dart';

/// The spots the user has already been to.
class VisitedProvider extends ChangeNotifier {
  VisitedProvider(this._repository);

  final PreferencesRepository _repository;

  Set<String> _ids = const {};
  bool _isLoaded = false;

  bool isVisited(String id) => _ids.contains(id);

  Future<void> load() async {
    try {
      _ids = (await _repository.getVisitedIds()).toSet();
    } catch (error) {
      debugPrint('Could not read the visited spots: $error');
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    // Saving before the stored list has been read would overwrite it.
    if (!_isLoaded) return;
    _ids = isVisited(id) ? _ids.difference({id}) : {..._ids, id};
    notifyListeners();
    try {
      await _repository.saveVisitedIds(_ids.toList());
    } catch (error) {
      debugPrint('Could not save the visited spots: $error');
    }
  }
}
