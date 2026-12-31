import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/empty_state.dart';
import '../providers/spot_provider.dart';
import '../widgets/horizontal_card_row.dart';
import '../widgets/search_field.dart';
import '../widgets/section_header.dart';
import '../widgets/spot_card.dart';
import '../widgets/spot_data_view.dart';
import '../widgets/spot_list_grid.dart';
import '../widgets/tour_card.dart';
import '../widgets/view_mode_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<SpotProvider>().clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SpotDataView(
        builder: (context, provider) => CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context)),
            if (provider.isSearching)
              ..._buildSearchResults(provider)
            else
              ..._buildSections(provider),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Semantics(
            header: true,
            child: Text(
              'Explore Bangladesh',
              style: context.textTheme.headlineSmall,
            ),
          ),
          SearchField(
            controller: _searchController,
            onChanged: context.read<SpotProvider>().search,
            onClear: _clearSearch,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSections(SpotProvider provider) {
    return [
      const SliverToBoxAdapter(child: SectionHeader(title: 'Tours')),
      SliverToBoxAdapter(
        child: HorizontalCardRow(
          cardWidth: 240,
          children: [for (final tour in provider.tours) TourCard(tour: tour)],
        ),
      ),
      const SliverToBoxAdapter(child: SectionHeader(title: 'What to visit')),
      SliverToBoxAdapter(
        child: HorizontalCardRow(
          cardWidth: 176,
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
        ),
      ),
      SpotListGrid(spots: provider.results),
    ];
  }
}
