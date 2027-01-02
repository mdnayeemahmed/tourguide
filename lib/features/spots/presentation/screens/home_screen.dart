import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/asset_paths.dart';
import '../../../bookmarks/presentation/widgets/bookmarks_button.dart';
import '../../../shared/presentation/widgets/empty_state.dart';
import '../../../visited/presentation/widgets/journey_card.dart';
import '../providers/spot_provider.dart';
import '../widgets/area_tile.dart';
import '../widgets/horizontal_card_row.dart';
import '../widgets/photo_app_bar.dart';
import '../widgets/search_field.dart';
import '../widgets/section_header.dart';
import '../widgets/spot_card.dart';
import '../widgets/spot_data_view.dart';
import '../widgets/spot_list_grid.dart';
import '../widgets/tour_card.dart';
import '../widgets/view_mode_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String name = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _search(String text) {
    context.read<SpotProvider>().search(text);
    // The search field stays in reach far down the page, but the results
    // start at the top.
    _scrollController.jumpTo(0);
  }

  void _showArea(String area) {
    _searchController.text = area;
    _search(area);
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<SpotProvider>().clearSearch();
    _scrollController.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final hasSearchText = context.select<SpotProvider, bool>(
      (provider) => provider.searchText.isNotEmpty,
    );

    return PopScope(
      // Back leaves the search first, and only then the app.
      canPop: !hasSearchText,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _clearSearch();
      },
      child: Scaffold(
        body: SpotDataView(
          builder: (context, provider) => CustomScrollView(
            controller: _scrollController,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              _buildAppBar(context, isSearching: provider.isSearching),
              if (provider.isSearching)
                ..._buildSearchResults(provider)
              else
                ..._buildSections(provider),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, {required bool isSearching}) {
    final textHeight = MediaQuery.textScalerOf(context).scale(24);
    final searchBar = PreferredSize(
      preferredSize: Size.fromHeight(textHeight + 56),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: SearchField(
                controller: _searchController,
                onChanged: _search,
                onClear: _clearSearch,
              ),
            ),
            const BookmarksButton(),
          ],
        ),
      ),
    );

    return PhotoAppBar(
      image: AssetPaths.homeCover,
      title: 'Explore Bangladesh',
      subtitle: 'Hills, beaches and forests to visit',
      toolbarHeight: 0,
      bottom: searchBar,
      // Makes room for the results and the keyboard.
      isFolded: isSearching,
    );
  }

  List<Widget> _buildSections(SpotProvider provider) {
    return [
      SliverToBoxAdapter(
        child: HorizontalCardRow(
          cardWidth: 104,
          children: [
            for (final MapEntry(key: area, value: count)
                in provider.areaCounts.entries)
              AreaTile(
                area: area,
                spotCount: count,
                onTap: () => _showArea(area),
              ),
          ],
        ),
      ),
      SliverToBoxAdapter(child: JourneyCard(spots: provider.spots)),
      const SliverToBoxAdapter(child: SectionHeader(title: 'Tours')),
      SliverToBoxAdapter(
        child: HorizontalCardRow(
          cardWidth: 280,
          children: [for (final tour in provider.tours) TourCard(tour: tour)],
        ),
      ),
      const SliverToBoxAdapter(child: SectionHeader(title: 'What to visit')),
      SliverToBoxAdapter(
        child: HorizontalCardRow(
          cardWidth: 224,
          children: [
            for (final spot in provider.featuredSpots) SpotGridCard(spot: spot),
          ],
        ),
      ),
      const SliverToBoxAdapter(
        child: SectionHeader(
          title: 'Tourist spots',
          trailing: ViewModeButton(),
        ),
      ),
      SpotListGrid(spots: provider.results),
    ];
  }

  List<Widget> _buildSearchResults(SpotProvider provider) {
    final count = provider.results.length;
    if (count == 0) {
      return [
        SliverEmptyState(
          icon: Icons.search_off,
          title: 'No spots found',
          message: 'Try another spot name or area.',
          actionLabel: 'Clear search',
          onAction: _clearSearch,
        ),
      ];
    }
    return [
      SliverToBoxAdapter(
        child: SectionHeader(
          title: count == 1 ? '1 spot found' : '$count spots found',
          trailing: const ViewModeButton(),
          isFirst: true,
        ),
      ),
      SpotListGrid(spots: provider.results),
    ];
  }
}
