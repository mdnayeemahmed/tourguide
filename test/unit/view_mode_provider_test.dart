import 'package:flutter_test/flutter_test.dart';
import 'package:tourguide/features/spots/presentation/providers/view_mode_provider.dart';

import '../helpers/test_data.dart';

void main() {
  test('starts as a list and remembers the grid after a restart', () async {
    final storage = FakePreferencesRepository();
    final provider = ViewModeProvider(storage);
    await provider.load();
    expect(provider.isGrid, isFalse);

    await provider.toggle();
    expect(provider.isGrid, isTrue);

    final reopened = ViewModeProvider(storage);
    await reopened.load();
    expect(reopened.isGrid, isTrue);
  });
}
