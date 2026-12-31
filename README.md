# Tour Guide BD

A Flutter app for finding tourist spots in Bangladesh by name or area, reading
the details and bookmarking the ones you want to visit. All content ships inside
the app, so it works without internet.

| Home | Grid view | Search | Details | Tour | Bookmarks |
|---|---|---|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Grid view](docs/screenshots/grid.png) | ![Search](docs/screenshots/search.png) | ![Details](docs/screenshots/details.png) | ![Tour](docs/screenshots/tour.png) | ![Bookmarks](docs/screenshots/bookmarks.png) |

## Features

- Search by spot, area or another spelling ("bandorbon" finds Bandarban), with
  famous spots first
- Suggested tours, and a What to visit row
- List and two-column grid, with the choice remembered
- Details with a photo gallery, visiting information and a map button
- Bookmarks saved on the phone, newest first, with Undo
- Light and dark theme, following the phone

## How to run

Built with **Flutter 3.50.3** (stable, Dart 3.14.3). Tested on Android.

```bash
flutter pub get
flutter run
```

Run the checks:

```bash
flutter analyze
flutter test
```

Build the APK, written to `build/app/outputs/flutter-apk/app-release.apk`:

```bash
flutter build apk --release
```

The release build is signed with the debug key, which is enough for review but
not for the Play Store.

## Folder structure

The code is grouped by feature. Each feature keeps its `data` (models and
repositories) apart from its `presentation` (providers, screens and widgets).

```
lib/
  main.dart
  app/                    App widget, theme, routes, asset paths
  features/
    spots/
      data/               TouristSpot, Tour, SpotRepository, map launcher
      presentation/       SpotProvider, ViewModeProvider,
                          Home, Details and Tour screens, cards
    bookmarks/
      presentation/       BookmarkProvider, Bookmark screen
    shared/
      data/               PreferencesRepository
      presentation/       Bottom navigation, empty state, image, snack bar
assets/
  data/                   spots.json, tours.json
  images/
test/
  unit/                   Search, bookmarks, view mode, preset data
  widget/                 Acceptance checklist, small screens, accessibility
```

Data flows one way: **JSON or shared_preferences → repository → provider →
widget**. Widgets never read files or preferences themselves.

## Why Provider

- The app has little state: the spots and search text, the bookmarks, and the
  list/grid choice. A `ChangeNotifier` for each is enough, without the events
  and states that Bloc would add.
- One `BookmarkProvider` above `MaterialApp` means a bookmark changed in Details
  updates Home and Bookmark at once.
- Providers receive their repository in the constructor, so tests replace the
  files and storage with simple fakes.

| Provider | Holds |
|---|---|
| `SpotProvider` | Spots, tours, search text, loading and error state |
| `BookmarkProvider` | Bookmarked spot ids, newest first |
| `ViewModeProvider` | List or grid |
| `MainNavProvider` | Selected bottom tab, so the empty Bookmark page can open Home |

## Packages

| Package | Used for |
|---|---|
| `provider` | State management |
| `shared_preferences` | Saving bookmarks and the list/grid choice |
| `url_launcher` | Opening the map app |
| `material_ui` | Flutter's Material widgets, which moved out of the SDK. `package:flutter/material.dart` is now deprecated |

## Photo credits

All photos come from Wikimedia Commons. They were resized and compressed for the
app, and those versions keep the licence of the original.

| File | Original | Author | Licence |
|---|---|---|---|
| `nilgiri_1.jpg` | [Nilgiri Hill Resort, Bandarban-Thanchi Road, Bandarban](https://commons.wikimedia.org/wiki/File:Nilgiri_Hill_Resort,_Bandarban-Thanchi_Road,_Bandarban.jpg) | Minhas Kamal | [CC0](http://creativecommons.org/publicdomain/zero/1.0/deed.en) |
| `nilgiri_2.jpg` | [Nilgiri Hill Resort, Nilgiri, Bandarban (9789)](https://commons.wikimedia.org/wiki/File:Nilgiri_Hill_Resort,_Nilgiri,_Bandarban_%289789%29.jpg) | Moheen Reeyad | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `nilgiri_3.jpg` | [Nilgiri, Bandarban, Bangladesh 2](https://commons.wikimedia.org/wiki/File:Nilgiri,_Bandarban,_Bangladesh_2.jpg) | Tanvir Rahat | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `nilachal_1.jpg` | [Nilachal, Bandarban (06)](https://commons.wikimedia.org/wiki/File:Nilachal,_Bandarban_%2806%29.jpg) | Moheen Reeyad | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `nilachal_2.jpg` | [Bandarban Nilachal Sunset](https://commons.wikimedia.org/wiki/File:Bandarban_Nilachal_Sunset.JPG) | Sourov0000 | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) |
| `nilachal_3.jpg` | [Nilachal bandarban](https://commons.wikimedia.org/wiki/File:Nilachal_bandarban.JPG) | Rony Barua | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `boga_lake_1.jpg` | [Boga Lake, Bandarban](https://commons.wikimedia.org/wiki/File:Boga_Lake,_Bandarban.jpg) | Mazharul Sabuz | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `boga_lake_2.jpg` | [Boga lake 02](https://commons.wikimedia.org/wiki/File:Boga_lake_02.jpg) | Rocky Masum | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `coxs_bazar_beach_1.jpg` | [Cox's Bazar beach (3991311)](https://commons.wikimedia.org/wiki/File:Cox%27s_Bazar_beach_%283991311%29.jpg) | Md Faysal Ahmed | [CC0](http://creativecommons.org/publicdomain/zero/1.0/deed.en) |
| `coxs_bazar_beach_2.jpg` | [Cox's Bazar sea beach 01](https://commons.wikimedia.org/wiki/File:Cox%27s_Bazar_sea_beach_01.jpg) | Tanweer Morshed | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) |
| `inani_beach_1.jpg` | [Inani Beach in the day (21 February 2014)](https://commons.wikimedia.org/wiki/File:Inani_Beach_in_the_day_%2821_February_2014%29.jpg) | Arjit Chowdhury | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `inani_beach_2.jpg` | [Inani Beach (Cox's Bazar)](https://commons.wikimedia.org/wiki/File:Inani_Beach_%28Cox%27s_Bazar%29.jpg) | Syed Sajidul Islam | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `saint_martins_1.jpg` | [A View of Saint Martin Beach](https://commons.wikimedia.org/wiki/File:A_View_of_Saint_Martin_Beach.jpg) | Muminur Rahman | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `saint_martins_2.jpg` | [Beautiful beach of Saint Martin's](https://commons.wikimedia.org/wiki/File:Beautiful_beach_of_Saint_Martin%27s.JPG) | Niaz.morshed | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) |
| `sajek_valley_1.jpg` | [Clouds at Sajek Valley 20171220](https://commons.wikimedia.org/wiki/File:Clouds_at_Sajek_Valley_20171220.jpg) | Sahriar ahmed tasvir | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `sajek_valley_2.jpg` | [A cottage at Sajek Valley](https://commons.wikimedia.org/wiki/File:A_cottage_at_Sajek_Valley.jpg) | Rocky Masum | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `sajek_valley_3.jpg` | [Dawn sight of sajek](https://commons.wikimedia.org/wiki/File:Dawn_sight_of_sajek.jpg) | খালিদ জে. হোসেইন | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `kaptai_lake_1.jpg` | [A day at Kaptai lake 08](https://commons.wikimedia.org/wiki/File:A_day_at_Kaptai_lake_08.jpg) | Owais Al Qarni | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `kaptai_lake_2.jpg` | [A day at Kaptai lake 01](https://commons.wikimedia.org/wiki/File:A_day_at_Kaptai_lake_01.jpg) | Owais Al Qarni | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `ratargul_1.jpg` | [Ratargul Swamp Forest, Sylhet](https://commons.wikimedia.org/wiki/File:Ratargul_Swamp_Forest,_Sylhet.jpg) | S M Mahfuzul Islam Rahat | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `ratargul_2.jpg` | [Ratargul-02](https://commons.wikimedia.org/wiki/File:Ratargul-02.jpg) | Abdulmominbd | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `jaflong_1.jpg` | [Jaflong Sylhet](https://commons.wikimedia.org/wiki/File:Jaflong_Sylhet.jpg) | Abdul Momin | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `jaflong_2.jpg` | [Jaflong Boat View 2](https://commons.wikimedia.org/wiki/File:Jaflong_Boat_View_2.jpg) | Russell Khan Akteruzzaman | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
