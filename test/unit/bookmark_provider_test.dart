import 'package:flutter_test/flutter_test.dart';
import 'package:tourguide/features/bookmarks/presentation/providers/bookmark_provider.dart';

import '../helpers/test_data.dart';

void main() {
  late FakePreferencesRepository storage;
  late BookmarkProvider provider;

  setUp(() async {
    storage = FakePreferencesRepository();
    provider = BookmarkProvider(storage);
    await provider.load();
  });

  test('toggle adds a bookmark, then removes it', () async {
    await provider.toggle('nilgiri');
    expect(provider.isBookmarked('nilgiri'), isTrue);

    await provider.toggle('nilgiri');
    expect(provider.isBookmarked('nilgiri'), isFalse);
  });

  test('keeps the newest bookmark first', () async {
    await provider.toggle('a');
    await provider.toggle('b');
    await provider.toggle('c');
    expect(provider.bookmarkedIds, ['c', 'b', 'a']);
  });

  test('restore puts a removed bookmark back in its old place', () async {
    for (final id in ['a', 'b', 'c']) {
      await provider.toggle(id);
    }
    await provider.toggle('b');
    await provider.restore('b', 1);
    expect(provider.bookmarkedIds, ['c', 'b', 'a']);
  });

  test('restore does not duplicate a spot bookmarked again', () async {
    await provider.toggle('a');
    await provider.restore('a', 0);
    expect(provider.bookmarkedIds, ['a']);
  });

  test('bookmarks remain after the app is reopened', () async {
    await provider.toggle('a');
    await provider.toggle('b');

    final reopened = BookmarkProvider(storage);
    await reopened.load();
    expect(reopened.bookmarkedIds, ['b', 'a']);
  });

  test('a tap before loading finishes cannot wipe saved bookmarks', () async {
    storage.bookmarkedIds = ['a'];
    final reopened = BookmarkProvider(storage);
    await reopened.toggle('b');
    expect(storage.bookmarkedIds, ['a']);
  });

  test('notifies listeners on every change', () async {
    var calls = 0;
    provider.addListener(() => calls++);
    await provider.toggle('a');
    await provider.toggle('a');
    expect(calls, 2);
  });
}
