import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/bandung_spots_data.dart';
import '../models/nongkrong_spot.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/spot_bottom_card.dart';
import 'spot_detail_screen.dart';

class MapExploreScreen extends StatefulWidget {
  final NongkrongSpot? focusedSpot;
  final int focusTrigger;
  final VoidCallback? onClearFocusedSpot;

  const MapExploreScreen({
    super.key,
    this.focusedSpot,
    this.focusTrigger = 0,
    this.onClearFocusedSpot,
  });

  @override
  State<MapExploreScreen> createState() => _MapExploreScreenState();
}

class _MapExploreScreenState extends State<MapExploreScreen> {
  final MapController _mapController = MapController();

  String _selectedCategory = 'Semua';
  NongkrongSpot? _selectedSpot;
  bool _isMapReady = false;

  @override
  void initState() {
    super.initState();
    if (widget.focusedSpot != null) {
      _selectedCategory = 'Semua';
      _selectedSpot = widget.focusedSpot;
    }
  }

  @override
  void didUpdateWidget(covariant MapExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusedSpot != null &&
        widget.focusTrigger != oldWidget.focusTrigger) {
      setState(() {
        _selectedCategory = 'Semua';
        _selectedSpot = widget.focusedSpot;
      });
      if (_isMapReady) {
        _mapController.move(widget.focusedSpot!.location, 15.2);
      }
    }
  }

  List<NongkrongSpot> get _filteredSpots {
    if (_selectedCategory == 'Semua') {
      return BandungSpotsData.spots;
    }
    return BandungSpotsData.spots
        .where((spot) => spot.category == _selectedCategory)
        .toList();
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
      if (_selectedSpot != null &&
          category != 'Semua' &&
          _selectedSpot!.category != category) {
        _selectedSpot = null;
      }
    });
  }

  void _onMarkerTap(NongkrongSpot spot) {
    setState(() => _selectedSpot = spot);
    if (_isMapReady) {
      _mapController.move(spot.location, 15.2);
    }
  }

  void _recenterToBandung() {
    setState(() => _selectedSpot = null);
    widget.onClearFocusedSpot?.call();
    if (_isMapReady) {
      _mapController.move(BandungSpotsData.bandungCenter, 12.6);
    }
  }

  void _openDetail(NongkrongSpot spot) {
    Navigator.of(context).push(
      AppTheme.smoothRoute(SpotDetailScreen(spot: spot)),
    );
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Coffee Shop':
        return Icons.coffee_rounded;
      case 'Rooftop & View':
        return Icons.landscape_rounded;
      case 'Culinary Space':
        return Icons.restaurant_rounded;
      case 'Co-Working & Cafe':
        return Icons.laptop_mac_rounded;
      default:
        return Icons.place_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final spots = _filteredSpots;
    final user = AuthService.instance.currentUser;
    final initialCenter =
        widget.focusedSpot?.location ?? BandungSpotsData.bandungCenter;
    final initialZoom = widget.focusedSpot != null ? 15.2 : 12.6;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: initialCenter,
              initialZoom: initialZoom,
              minZoom: 10.5,
              maxZoom: 18.0,
              onMapReady: () {
                _isMapReady = true;
                if (widget.focusedSpot != null) {
                  _mapController.move(widget.focusedSpot!.location, 15.2);
                }
              },
              onTap: (_, __) {
                if (_selectedSpot != null) {
                  setState(() => _selectedSpot = null);
                }
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.nongkrong_maps',
              ),
              MarkerLayer(
                markers: spots.map((spot) {
                  final isSelected = _selectedSpot?.id == spot.id;

                  return Marker(
                    point: spot.location,
                    width: isSelected ? 62 : 48,
                    height: isSelected ? 66 : 52,
                    alignment: Alignment.topCenter,
                    child: GestureDetector(
                      onTap: () => _onMarkerTap(spot),
                      child: AnimatedScale(
                        scale: isSelected ? 1.14 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutBack,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: isSelected ? 46 : 38,
                              height: isSelected ? 46 : 38,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppTheme.darkBlue
                                    : AppTheme.primaryBlue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppTheme.surfaceWhite,
                                  width: 2.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.darkBlue.withValues(
                                      alpha: isSelected ? 0.38 : 0.24,
                                    ),
                                    blurRadius: isSelected ? 14 : 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Icon(
                                _categoryIcon(spot.category),
                                size: isSelected ? 22 : 18,
                                color: AppTheme.surfaceWhite,
                              ),
                            ),
                            Container(
                              width: 10,
                              height: 6,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppTheme.darkBlue
                                    : AppTheme.primaryBlue,
                                borderRadius: const BorderRadius.vertical(
                                  bottom: Radius.circular(6),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceWhite.withValues(alpha: 0.96),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppTheme.borderSoft),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.darkBlue.withValues(alpha: 0.09),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppTheme.ultraSoftBlue,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.location_city_rounded,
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
                                'Peta Nongkrong Bandung',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                              Text(
                                user != null
                                    ? 'Hai, ${user.fullName} • ${spots.length} titik aktif'
                                    : '${spots.length} titik tempat nongkrong',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: _recenterToBandung,
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: AppTheme.ultraSoftBlue,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppTheme.softBlue),
                            ),
                            child: const Icon(
                              Icons.my_location_rounded,
                              size: 19,
                              color: AppTheme.primaryBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    scrollDirection: Axis.horizontal,
                    itemCount: BandungSpotsData.categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = BandungSpotsData.categories[index];
                      final isSelected = _selectedCategory == category;

                      return GestureDetector(
                        onTap: () => _selectCategory(category),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppTheme.primaryBlue
                                : AppTheme.surfaceWhite.withValues(alpha: 0.96),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isSelected
                                  ? AppTheme.primaryBlue
                                  : AppTheme.borderSoft,
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.darkBlue.withValues(
                                  alpha: isSelected ? 0.22 : 0.06,
                                ),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (category != 'Semua') ...[
                                Icon(
                                  _categoryIcon(category),
                                  size: 15,
                                  color: isSelected
                                      ? AppTheme.surfaceWhite
                                      : AppTheme.primaryBlue,
                                ),
                                const SizedBox(width: 6),
                              ],
                              Text(
                                category,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppTheme.surfaceWhite
                                      : AppTheme.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: SpotBottomCard(
                spot: _selectedSpot,
                onClose: () => setState(() => _selectedSpot = null),
                onViewDetail: () {
                  final spot = _selectedSpot;
                  if (spot != null) {
                    _openDetail(spot);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}