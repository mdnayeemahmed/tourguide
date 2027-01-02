import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tourguide/app/app.dart';
import 'package:tourguide/features/spots/data/models/thing_to_visit.dart';
import 'package:tourguide/features/spots/data/models/tour.dart';
import 'package:tourguide/features/spots/data/models/tourist_spot.dart';
import 'package:tourguide/features/spots/presentation/widgets/thing_card.dart';

import '../helpers/test_data.dart';

/// An overflow fails a widget test, so visiting every screen is the check.
void main() {
  const longSpot = TouristSpot(
    id: 'long',
    name: 'Ratargul Swamp Forest Viewpoint',
    area: 'Moulvibazar and Sylhet',
    description: 'A freshwater swamp forest near Sylhet.',
    images: ['assets/images/missing.jpg', 'assets/images/missing.jpg'],
    thingsToVisit: [
      ThingToVisit(
        name: 'Boat ride through the flooded trees',
        description: 'Small boats pass quietly between the trees.',
        image: 'assets/images/missing.jpg',
      ),
    ],
    bestTime: 'July to October, when the forest is flooded',
    howToGo: 'Take an auto-rickshaw from Sylhet to the boat landing.',
    entryFee: 'Paid at the boat landing. Fees differ by visitor type.',
    latitude: 25,
    longitude: 92,
    isFeatured: true,
  );

  for (final (isGrid, textScale) in [
    (false, 1.0),
    (true, 1.0),
    (false, 2.0),
    (true, 2.0),
  ]) {
    testWidgets(
      'no overflow at 320 px, ${isGrid ? 'grid' : 'list'}, text x$textScale',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(320, 568);
        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);

        await tester.pumpWidget(
          App(
            spotRepository: FakeSpotRepository(
              spots: [
                longSpot,
                buildSpot('other', name: 'Jaflong'),
              ],
              tours: const [
                Tour(
                  id: 'tour',
                  title: 'Sylhet nature and tea gardens',
                  days: 2,
                  coverImage: 'assets/images/missing.jpg',
                  spotIds: ['long'],
                ),
              ],
            ),
            preferencesRepository: FakePreferencesRepository()
              ..isGrid = isGrid
              ..bookmarkedIds = ['long', 'other']
              ..visitedIds = ['long'],
          ),
        );
        await tester.pumpAndSettle();

        Future<void> scrollToEnd() async {
          await tester.drag(
            find.byType(Scrollable).hitTestable().first,
            const Offset(0, -3000),
          );
          await tester.pumpAndSettle();
        }

        final navigator = tester.state<NavigatorState>(find.byType(Navigator));

        await tester.dragFrom(const Offset(160, 400), const Offset(0, -3000));
        await tester.pumpAndSettle();

        for (final (route, id) in [('/tour', 'tour'), ('/details', 'long')]) {
          navigator.pushNamed(route, arguments: id);
          await tester.pumpAndSettle();
          final thing = find.byType(ThingCard);
          if (thing.evaluate().isNotEmpty) {
            await tester.ensureVisible(thing);
            await tester.pumpAndSettle();
            await tester.tap(thing);
            await tester.pumpAndSettle();
            navigator.pop();
            await tester.pumpAndSettle();
          }
          await tester.dragFrom(const Offset(160, 400), const Offset(0, -3000));
          await tester.pumpAndSettle();
          navigator.pop();
          await tester.pumpAndSettle();
        }

        navigator.pushNamed('/bookmarks');
        await tester.pumpAndSettle();
        await scrollToEnd();
      },
    );
  }

  testWidgets('meets the tap target and label guidelines', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      App(
        spotRepository: FakeSpotRepository(spots: [longSpot]),
        preferencesRepository: FakePreferencesRepository(),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantics.dispose();
  });
}
