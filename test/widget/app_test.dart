import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tourguide/app/app.dart';
import 'package:tourguide/features/spots/data/models/thing_to_visit.dart';
import 'package:tourguide/features/spots/data/models/tour.dart';
import 'package:tourguide/features/spots/presentation/screens/details_screen.dart';
import 'package:tourguide/features/spots/presentation/widgets/area_tile.dart';
import 'package:tourguide/features/spots/presentation/widgets/spot_card.dart';

import '../helpers/test_data.dart';

void main() {
  late FakeSpotRepository spots;
  late FakePreferencesRepository storage;

  setUp(() {
    storage = FakePreferencesRepository();
    spots = FakeSpotRepository(
      spots: [
        buildSpot('boga', name: 'Boga Lake', area: 'Bandarban'),
        buildSpot(
          'nilgiri',
          name: 'Nilgiri',
          area: 'Bandarban',
          thingsToVisit: const [
            ThingToVisit(
              name: 'Sunrise viewpoint',
              description: 'Clouds fill the valley at dawn.',
              image: 'assets/images/missing.jpg',
            ),
          ],
          isFamous: true,
        ),
        buildSpot('ratargul', name: 'Ratargul Swamp Forest'),
      ],
      tours: const [
        Tour(
          id: 'hills',
          title: 'Bandarban hills',
          days: 3,
          coverImage: 'assets/images/missing.jpg',
          spotIds: ['nilgiri', 'boga'],
        ),
      ],
    );
  });

  Future<void> openApp(WidgetTester tester, {Size? size}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size ?? const Size(400, 1400);
    addTearDown(tester.view.reset);
    // A new key gives fresh providers, like closing and reopening the app.
    await tester.pumpWidget(
      App(
        key: UniqueKey(),
        spotRepository: spots,
        preferencesRepository: storage,
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder bookmarkIcon(String name) => find.byTooltip('Bookmark $name');
  Finder removeIcon(String name) =>
      find.byTooltip('Remove $name from bookmarks');

  testWidgets('searching an area lists its famous spots first', (tester) async {
    await openApp(tester);
    await tester.enterText(find.byType(TextField), 'bandarban');
    await tester.pumpAndSettle();

    expect(find.text('2 spots found'), findsOneWidget);
    final nilgiri = tester.getTopLeft(find.text('Nilgiri')).dy;
    final boga = tester.getTopLeft(find.text('Boga Lake')).dy;
    expect(nilgiri, lessThan(boga));
  });

  testWidgets('tapping an area tile lists its spots', (tester) async {
    await openApp(tester);
    await tester.tap(find.widgetWithText(AreaTile, 'Bandarban'));
    await tester.pumpAndSettle();
    expect(find.text('2 spots found'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Bandarban'), findsOneWidget);
  });

  testWidgets('no match shows a message, and the button clears the search', (
    tester,
  ) async {
    await openApp(tester);
    await tester.enterText(find.byType(TextField), 'Paris');
    await tester.pumpAndSettle();
    expect(find.text('No spots found'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Tourist spots'), findsOneWidget);
    expect(find.text('Paris'), findsNothing);
  });

  testWidgets('the search field keeps focus while typing and clearing', (
    tester,
  ) async {
    await openApp(tester);
    await tester.showKeyboard(find.byType(TextField));
    final field = tester.state(find.byType(EditableText));

    for (final text in ['b', 'ba', '']) {
      tester.testTextInput.enterText(text);
      await tester.pumpAndSettle();
      expect(tester.state(find.byType(EditableText)), same(field));
      expect(tester.testTextInput.hasAnyClients, isTrue);
    }
  });

  testWidgets('Back clears the search before it leaves the app', (
    tester,
  ) async {
    var exits = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemNavigator.pop') exits++;
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await openApp(tester);
    await tester.tap(find.widgetWithText(AreaTile, 'Bandarban'));
    await tester.pumpAndSettle();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(exits, 0);
    expect(find.text('Tourist spots'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Bandarban'), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(exits, 1);
  });

  testWidgets('search stays in reach at the end of the page', (tester) async {
    await openApp(tester, size: const Size(400, 600));
    await tester.dragFrom(const Offset(200, 450), const Offset(0, -3000));
    await tester.pumpAndSettle();
    expect(find.text('Explore Bangladesh').hitTestable(), findsNothing);

    await tester.enterText(find.byType(TextField), 'nilgiri');
    await tester.pumpAndSettle();
    expect(find.text('1 spot found').hitTestable(), findsOneWidget);
  });

  testWidgets('bookmarking in Details updates Home and Bookmark', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.text('Nilgiri'));
    await tester.pumpAndSettle();
    expect(find.byType(DetailsScreen), findsOneWidget);
    expect(find.text('About nilgiri'), findsOneWidget);

    await tester.tap(bookmarkIcon('Nilgiri'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(removeIcon('Nilgiri'), findsOneWidget);

    await tester.tap(find.byTooltip('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Nilgiri'), findsOneWidget);
    expect(find.text('Boga Lake'), findsNothing);
  });

  testWidgets('Undo restores a removed bookmark in its place', (tester) async {
    storage.bookmarkedIds = ['boga', 'nilgiri', 'ratargul'];
    await openApp(tester);
    await tester.tap(find.byTooltip('Bookmarks'));
    await tester.pumpAndSettle();

    await tester.tap(removeIcon('Nilgiri'));
    await tester.pumpAndSettle();
    expect(storage.bookmarkedIds, ['boga', 'ratargul']);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Nilgiri'), findsOneWidget);
    expect(storage.bookmarkedIds, ['boga', 'nilgiri', 'ratargul']);
  });

  testWidgets('the Undo message goes away by itself', (tester) async {
    storage.bookmarkedIds = ['boga'];
    await openApp(tester);
    await tester.tap(find.byTooltip('Bookmarks'));
    await tester.pumpAndSettle();
    await tester.tap(removeIcon('Boga Lake'));
    await tester.pumpAndSettle();
    expect(find.text('Undo'), findsOneWidget);

    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.text('Undo'), findsNothing);
  });

  testWidgets('empty Bookmark page leads back to Home', (tester) async {
    await openApp(tester);
    await tester.tap(find.byTooltip('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('No bookmarks yet'), findsOneWidget);

    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Bangladesh'), findsOneWidget);
  });

  testWidgets('bookmarks and the grid choice remain after reopening', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(bookmarkIcon('Boga Lake'));
    await tester.tap(find.byTooltip('Show as grid'));
    await tester.pumpAndSettle();

    await openApp(tester);
    expect(find.byType(SpotGridCard), findsWidgets);
    expect(find.byType(SpotListCard), findsNothing);
    expect(removeIcon('Boga Lake'), findsOneWidget);
  });

  testWidgets('Bookmark switches between list and grid', (tester) async {
    storage.bookmarkedIds = ['boga', 'nilgiri'];
    await openApp(tester);
    await tester.tap(find.byTooltip('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.byType(SpotListCard), findsNWidgets(2));

    await tester.tap(find.byTooltip('Show as grid'));
    await tester.pumpAndSettle();
    expect(find.byType(SpotGridCard), findsNWidgets(2));

    // Tapping the layout already in use changes nothing.
    await tester.tap(find.byTooltip('Show as grid'));
    await tester.pumpAndSettle();
    expect(find.byType(SpotGridCard), findsNWidgets(2));

    await tester.tap(find.byTooltip('Show as list'));
    await tester.pumpAndSettle();
    expect(find.byType(SpotListCard), findsNWidgets(2));
  });

  testWidgets('a tour lists its spots in order and opens one', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Bandarban hills'));
    await tester.pumpAndSettle();
    final first = tester.getTopLeft(find.text('Nilgiri')).dy;
    final second = tester.getTopLeft(find.text('Boga Lake')).dy;
    expect(first, lessThan(second));

    await tester.tap(find.text('Boga Lake'));
    await tester.pumpAndSettle();
    expect(find.text('About boga'), findsOneWidget);
  });

  testWidgets('a thing to visit opens its photo and details', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Nilgiri'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sunrise viewpoint'));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('Clouds fill the valley at dawn.'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('marking a spot as visited updates Home and is remembered', (
    tester,
  ) async {
    await openApp(tester);
    expect(find.text('0 of 3 spots visited'), findsOneWidget);

    await tester.tap(find.text('Nilgiri'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark as visited'));
    await tester.pumpAndSettle();
    expect(find.text('Visited'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 3 spots visited'), findsOneWidget);

    await openApp(tester);
    expect(find.text('1 of 3 spots visited'), findsOneWidget);
  });

  testWidgets('a photo opens full screen and zooms on double tap', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.text('Nilgiri'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(200, 150));
    await tester.pumpAndSettle();
    expect(find.text('1 of 1'), findsOneWidget);

    final viewer = tester.widget<InteractiveViewer>(
      find.byType(InteractiveViewer),
    );
    double scale() =>
        viewer.transformationController!.value.getMaxScaleOnAxis();
    for (final expected in [2.5, 1.0]) {
      await tester.tapAt(const Offset(200, 700));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tapAt(const Offset(200, 700));
      await tester.pumpAndSettle();
      expect(scale(), expected);
    }
  });

  testWidgets('Details links to the other spots in the area', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Nilgiri'));
    await tester.pumpAndSettle();
    expect(find.text('More to visit in Bandarban'), findsOneWidget);
    expect(find.text('Ratargul Swamp Forest'), findsNothing);

    await tester.tap(find.text('Boga Lake'));
    await tester.pumpAndSettle();
    expect(find.text('About boga'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('About nilgiri'), findsOneWidget);
  });

  testWidgets('a spot alone in its area shows no empty section', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.text('Ratargul Swamp Forest'));
    await tester.pumpAndSettle();
    expect(find.textContaining('More to visit'), findsNothing);
  });

  testWidgets('missing optional fields show no empty labels', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Boga Lake'));
    await tester.pumpAndSettle();

    for (final label in [
      'Best time to visit',
      'How to get there',
      'Entry fee',
      'What to visit here',
      'Open in map',
    ]) {
      expect(find.text(label), findsNothing, reason: label);
    }
  });

  testWidgets('a failed load shows Retry, which recovers', (tester) async {
    spots.shouldFail = true;
    await openApp(tester);
    expect(find.text('Something went wrong'), findsOneWidget);

    spots.shouldFail = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Bangladesh'), findsOneWidget);
  });
}
