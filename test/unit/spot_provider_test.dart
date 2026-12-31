import 'package:flutter_test/flutter_test.dart';
import 'package:tourguide/features/spots/presentation/providers/spot_provider.dart';

import '../helpers/test_data.dart';

void main() {
  late FakeSpotRepository repository;
  late SpotProvider provider;

  List<String> resultIds() => [for (final spot in provider.results) spot.id];

  setUp(() async {
    repository = FakeSpotRepository(
      spots: [
        buildSpot(
          'boga',
          name: 'Boga Lake',
          area: 'Bandarban',
          aliases: ['bandorbon'],
        ),
        buildSpot(
          'nilgiri',
          name: 'Nilgiri',
          area: 'Bandarban',
          aliases: ['bandorbon', 'nilgiri hills'],
          isFamous: true,
        ),
        buildSpot('inani', name: 'Inani Beach', area: 'Cox’s Bazar'),
        buildSpot(
          'nilachal',
          name: 'Nilachal',
          area: 'Bandarban',
          aliases: ['bandorbon'],
          isFamous: true,
        ),
      ],
    );
    provider = SpotProvider(repository);
    await provider.loadData();
  });

  group('search', () {
    test('returns every spot in file order when empty', () {
      expect(resultIds(), ['boga', 'nilgiri', 'inani', 'nilachal']);
      expect(provider.isSearching, isFalse);
    });

    test('lists the famous spots of an area first', () {
      provider.search('Bandarban');
      expect(resultIds(), ['nilgiri', 'nilachal', 'boga']);
    });

    test('finds the same spots by another spelling', () {
      provider.search('Bandarban');
      final byArea = resultIds();
      provider.search('bandorbon');
      expect(resultIds(), byArea);
    });

    test('matches part of a spot name', () {
      provider.search('inan');
      expect(resultIds(), ['inani']);
    });

    test('ignores case, spaces and punctuation', () {
      for (final text in ['COXS BAZAR', "cox's bazar", '  coxsbazar ']) {
        provider.search(text);
        expect(resultIds(), ['inani'], reason: text);
      }
    });

    test('returns nothing when there is no match', () {
      provider.search('Paris');
      expect(resultIds(), isEmpty);
      expect(provider.isSearching, isTrue);
    });

    test('treats blank text as no search', () {
      provider.search('   ');
      expect(resultIds(), hasLength(4));
      expect(provider.isSearching, isFalse);
    });

    test('clearSearch brings every spot back', () {
      provider
        ..search('Paris')
        ..clearSearch();
      expect(resultIds(), hasLength(4));
    });
  });

  test('a failed load reports an error, and loading again recovers', () async {
    repository.shouldFail = true;
    await provider.loadData();
    expect(provider.status, LoadStatus.error);

    repository.shouldFail = false;
    await provider.loadData();
    expect(provider.status, LoadStatus.ready);
  });

  test('spotsNear lists the rest of the area, famous first', () {
    final near = provider.spotsNear(provider.spotById('nilgiri')!);
    expect([for (final spot in near) spot.id], ['nilachal', 'boga']);

    expect(provider.spotsNear(provider.spotById('inani')!), isEmpty);
  });

  test('spotsByIds keeps the order and skips unknown ids', () {
    final spots = provider.spotsByIds(['inani', 'gone', 'boga']);
    expect([for (final spot in spots) spot.id], ['inani', 'boga']);
  });
}
