import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/bandung_spots_data.dart';
import '../models/nongkrong_spot.dart';
import '../theme/app_theme.dart';
import '../widgets/scroll_reveal_item.dart';
import '../widgets/spot_list_card.dart';
import 'spot_detail_screen.dart';

class SpotListScreen extends StatefulWidget {
  final ValueChanged<NongkrongSpot>? onLocateSpotOnMap;

  const SpotListScreen({
    super.key,
    this.onLocateSpotOnMap,
  });

  @override
  State<SpotListScreen> createState() => _SpotListScreenState();
}

class _SpotListScreenState extends State<SpotListScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedCategory = 'Semua';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<NongkrongSpot> get _filteredSpots {
    return BandungSpotsData.spots.where((spot) {
      final matchesCategory =
          _selectedCategory == 'Semua' || spot.category == _selectedCategory;
      if (!matchesCategory) return false;

      if (_searchQuery.isEmpty) return true;

      return spot.name.toLowerCase().contains(_searchQuery) ||
          spot.area.toLowerCase().contains(_searchQuery) ||
          spot.address.toLowerCase().contains(_searchQuery) ||
          spot.highlights.any(
            (item) => item.toLowerCase().contains(_searchQuery),
          );
    }).toList();
  }

  void _openDetail(NongkrongSpot spot) {
    Navigator.of(context).push(
      AppTheme.smoothRoute(SpotDetailScreen(spot: spot)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spots = _filteredSpots;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header & Kolom Pencarian
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              decoration: BoxDecoration(
                color: AppTheme.surfaceWhite,
                border: const Border(
                  bottom: BorderSide(color: AppTheme.borderSoft, width: 1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.darkBlue.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppTheme.ultraSoftBlue,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: const Icon(
                          Icons.format_list_bulleted_rounded,
                          color: AppTheme.primaryBlue,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Daftar Tempat Nongkrong',
                              style: GoogleFonts.poppins(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            Text(
                              'Menampilkan ${spots.length} dari ${BandungSpotsData.spots.length} lokasi di Bandung',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _searchController,
                    style: GoogleFonts.poppins(
                      fontSize: 13.5,
                      color: AppTheme.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Cari nama kafe, Braga, Dago, Punclut...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                FocusScope.of(context).unfocus();
                              },
                              icon: const Icon(Icons.close_rounded, size: 19),
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: BandungSpotsData.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = BandungSpotsData.categories[index];
                        final isSelected = _selectedCategory == category;

                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedCategory = category),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primaryBlue
                                  : AppTheme.inputFill,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primaryBlue
                                    : AppTheme.borderSoft,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                category,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppTheme.surfaceWhite
                                      : AppTheme.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: spots.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 68,
                              height: 68,
                              decoration: BoxDecoration(
                                color: AppTheme.ultraSoftBlue,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: const Icon(
                                Icons.search_off_rounded,
                                size: 34,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Tempat nongkrong tidak ditemukan',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Coba kata kunci lain atau pilih kategori "Semua".',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 12.5,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 16),
                            OutlinedButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _selectedCategory = 'Semua');
                              },
                              child: const Text('Reset Pencarian & Filter'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      key: ValueKey('${_selectedCategory}_$_searchQuery'),
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      itemCount: spots.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final spot = spots[index];
                        return ScrollRevealItem(
                          index: index,
                          child: SpotListCard(
                            spot: spot,
                            onTap: () => _openDetail(spot),
                            onLocateTap: widget.onLocateSpotOnMap == null
                                ? null
                                : () => widget.onLocateSpotOnMap!(spot),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}