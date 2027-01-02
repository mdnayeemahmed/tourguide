import 'package:flutter_test/flutter_test.dart';
import 'package:tourguide/features/visited/presentation/providers/visited_provider.dart';

import '../helpers/test_data.dart';

void main() {
  late FakePreferencesRepository storage;

  setUp(() => storage = FakePreferencesRepository());

  test('toggle marks a spot, then takes the mark away', () async {
    final provider = VisitedProvider(storage);
    await provider.load();
    await provider.toggle('nilgiri');
    expect(provider.isVisited('nilgiri'), isTrue);
    await provider.toggle('nilgiri');
    expect(provider.isVisited('nilgiri'), isFalse);
  });

  test('visited spots remain after reopening', () async {
    final provider = VisitedProvider(storage);
    await provider.load();
    await provider.toggle('nilgiri');

    final reopened = VisitedProvider(storage);
    await reopened.load();
    expect(reopened.isVisited('nilgiri'), isTrue);
  });

  test('a tap before the saved list is read does not erase it', () async {
    storage.visitedIds = ['boga'];
    final provider = VisitedProvider(storage);
    await provider.toggle('nilgiri');
    expect(storage.visitedIds, ['boga']);
  });
}
