# Tour Guide BD

A Flutter app for finding tourist spots in Bangladesh by name or area, reading
the details and bookmarking the ones you want to visit. All content ships inside
the app, so it works without internet.

It ships with **10 spots** in **4 areas** (Bandarban, Cox's Bazar, Rangamati and
Sylhet) and **3 suggested tours**.

**Contents:** [Screenshots](#screenshots) · [Features](#features) ·
[How to run](#how-to-run) · [Folder structure](#folder-structure) ·
[Why Provider](#why-provider) · [Packages](#packages) · [Tests](#tests) ·
[Photo credits](#photo-credits)

## Screenshots

| Home | Search | Grid view | Bookmarks |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/home.png" alt="Home screen" width="200"> | <img src="docs/screenshots/search.png" alt="Search screen" width="200"> | <img src="docs/screenshots/grid.png" alt="Grid view screen" width="200"> | <img src="docs/screenshots/bookmarks.png" alt="Bookmarks screen" width="200"> |

| Spot details | What to visit here | Tour |
|:---:|:---:|:---:|
| <img src="docs/screenshots/details.png" alt="Spot details screen" width="200"> | <img src="docs/screenshots/things_to_visit.png" alt="What to visit here screen" width="200"> | <img src="docs/screenshots/tour.png" alt="Tour screen" width="200"> |

## Features

### Home

- **Search:** filters the tourist spots while you type, by name, area or another
  spelling. "Bandarban" and "bandorbon" give the same results, and case, spaces
  and punctuation are ignored. The search bar stays on screen while scrolling.
- **Famous spots first:** searching an area lists its best-known spots at the top.
  They carry a star on their card.
- **Area tiles:** show how many spots an area has, and one tap lists them. Back
  leaves the search first, and only then the app.
- **Your journey:** a progress ring counts the spots you have visited.
- **Tours:** suggested trips with their length. Opening one lists its spots in
  visiting order.
- **What to visit:** a short row of featured spots.
- **List and grid view:** a two-part switch changes the layout, also on the Bookmark
  page, and the choice is remembered after a restart.
- **No results:** a clear message with a button to reset the search.

### Details

- **Photo gallery:** swipe through the photos of a spot. Tap one to see it on the
  full screen, and pinch or double-tap to zoom.
- **Mark as visited:** adds the spot to your journey and puts a tick on its card.
- **Share:** sends the details and a map link through any app on the phone.
- **Visiting information:** description, best time to visit, how to get there
  and entry fee. Anything unknown is hidden instead of shown empty.
- **What to visit here:** the things to see or do at the spot, each with its own
  photo and description. Tap one for a larger view.
- **More to visit in the area:** the other spots nearby, each opening its own
  details.
- **Open in map:** always at the bottom of the screen, and opens the location in
  the phone's map app.

### Bookmarks

- **Always in reach:** a button beside the search bar opens the page and shows how
  many spots are saved.
- **One tap to save:** the icon updates on every screen at once.
- **Saved on the phone:** bookmarks remain after closing the app, newest first.
- **Undo:** a removed bookmark can be put back in its old place.

### Everywhere

- **Branded start:** a native splash screen and launcher icon.
- **Works offline:** all content is inside the app. Only the map needs internet.
- **Light and dark theme:** follows the phone's setting.
- **Accessible:** labelled icon buttons, 48 px tap areas, and layouts tested from
  320 px wide with double-size text.
- **Error handling:** a Retry button if the data cannot load, and a placeholder
  if a photo cannot.

## How to run

Built with **Flutter 3.50.3** (stable, Dart 3.14.3). Tested on Android.

```bash
git clone https://github.com/mdnayeemahmed/tourguide.git
cd tourguide
flutter pub get
flutter run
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
      data/               TouristSpot, ThingToVisit and Tour models,
                          SpotRepository, map launcher, sharing
      presentation/       SpotProvider, ViewModeProvider,
                          Home, Details, Tour and Photo screens, cards
    bookmarks/
      presentation/       BookmarkProvider, Bookmark screen, button
    visited/
      presentation/       VisitedProvider, button, progress card
    shared/
      data/               PreferencesRepository
      presentation/       Empty state, image, snack bar
assets/
  data/                   spots.json, tours.json
  images/                 Photos of the spots and things to visit
docs/
  screenshots/            Images used in this file
test/
  helpers/                Sample data and fake repositories
  unit/                   Search, bookmarks, view mode, preset data
  widget/                 Acceptance checklist, small screens, accessibility
```

Data flows one way: **JSON or shared_preferences → repository → provider →
widget**. Widgets never read files or preferences themselves.

## Why Provider

- The app has little state: the spots and search text, the bookmarks, the visited
  spots, and the list/grid choice. A `ChangeNotifier` for each is enough, without the events
  and states that Bloc would add.
- One `BookmarkProvider` above `MaterialApp` means a bookmark changed in Details
  updates Home and Bookmark at once.
- Providers receive their repository in the constructor, so tests replace the
  files and storage with simple fakes.

| Provider | Holds |
|---|---|
| `SpotProvider` | Spots, tours, search text, loading and error state |
| `BookmarkProvider` | Bookmarked spot ids, newest first |
| `VisitedProvider` | Ids of the visited spots |
| `ViewModeProvider` | List or grid |

## Packages

| Package | Used for |
|---|---|
| `provider` | State management |
| `shared_preferences` | Saving bookmarks, visited spots and the list/grid choice |
| `url_launcher` | Opening the map app |
| `share_plus` | The phone's share sheet |
| `material_ui` | Flutter's Material widgets, which moved out of the SDK. `package:flutter/material.dart` is now deprecated |

## Tests

```bash
flutter analyze
flutter test
```

- **Unit tests:** search and ordering, bookmarks and Undo, visited spots,
  sharing, the list/grid choice, and the JSON files (every photo exists, every
  tour stop is a real spot).
- **Widget tests:** the main user journeys, error and empty states, and layouts at
  320 px wide with double-size text.

## Photo credits

All photos come from Wikimedia Commons. They were resized and compressed for the
app, and those versions keep the licence of the original.

<details>
<summary>Show the author and licence of each photo</summary>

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
| `thing_keokradong.jpg` | [Keokradong, Ruma, Bandarban, Bangladesh](https://commons.wikimedia.org/wiki/File:Keokradong,_Ruma,_Bandarban,_Bangladesh.jpg) | Shamim2838 | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_kolatoli.jpg` | [Coxbazar](https://commons.wikimedia.org/wiki/File:Coxbazar.jpg) | Farhan7662 | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_marine_drive.jpg` | [Marine drive, Cox's Bazar](https://commons.wikimedia.org/wiki/File:Marine_drive,_Cox%27s_Bazar.jpg) | Masum-al-Hasan Rocky | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_inani_stones.jpg` | [Coral rocks, Inani Beach](https://commons.wikimedia.org/wiki/File:Coral_rocks,_Inani_Beach.jpg) | Mp3moment | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_chera_dwip.jpg` | [Chera Dip 01](https://commons.wikimedia.org/wiki/File:Chera_Dip_01.jpg) | Muminur Rahman | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_martin_sunrise.jpg` | [Sunrise on St. Martin Island, Chittagong, Bangladesh](https://commons.wikimedia.org/wiki/File:Sunrise_on_St._Martin_Island,_Chittagong,_Bangladesh.jpg) | Tahmid Munaz from Sydney, Australia | [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0) |
| `thing_sajek_helipad.jpg` | [Helipad, Sajek Valley 06](https://commons.wikimedia.org/wiki/File:Helipad,_Sajek_Valley_06.jpg) | Masum-al-Hasan Rocky | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_konglak.jpg` | [Konglak Hill 3 at Sajek;Rangamati;Bangladesh](https://commons.wikimedia.org/wiki/File:Konglak_Hill_3_at_Sajek;Rangamati;Bangladesh.jpg) | ইয়াছিন আরফাত মাক্কী | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_shuvolong.jpg` | [Kaptai lake (shuvolang)](https://commons.wikimedia.org/wiki/File:Kaptai_lake_%28shuvolang%29.jpg) | Salma Saba | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_hanging_bridge.jpg` | [Hanging Bridge at Kaptai Lake (1)](https://commons.wikimedia.org/wiki/File:Hanging_Bridge_at_Kaptai_Lake_%281%29.jpg) | Moheen Reeyad | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_ratargul_boat.jpg` | [Boat journey in ratargul swamp forest Sylhet, Bangladesh](https://commons.wikimedia.org/wiki/File:Boat_journey_in_ratargul_swamp_forest_Sylhet,_Bangladesh.jpg) | MoonlitFrames | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) |
| `thing_jaflong_stones.jpg` | [Stone of Jaflong](https://commons.wikimedia.org/wiki/File:Stone_of_Jaflong.jpg) | Mahjuja Islam | [CC0](http://creativecommons.org/publicdomain/zero/1.0/deed.en) |

</details>
