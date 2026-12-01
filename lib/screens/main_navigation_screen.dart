import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/nongkrong_spot.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'map_explore_screen.dart';
import 'spot_list_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  NongkrongSpot? _focusedSpotOnMap;
  int _mapFocusTrigger = 0;

  void _openSpotOnMap(NongkrongSpot spot) {
    setState(() {
      _focusedSpotOnMap = spot;
      _mapFocusTrigger++;
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      MapExploreScreen(
        focusedSpot: _focusedSpotOnMap,
        focusTrigger: _mapFocusTrigger,
        onClearFocusedSpot: () {
          setState(() => _focusedSpotOnMap = null);
        },
      ),
      SpotListScreen(
        onLocateSpotOnMap: _openSpotOnMap,
      ),
      const AboutScreen(),
    ];

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceWhite,
          border: const Border(
            top: BorderSide(color: AppTheme.borderSoft, width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.darkBlue.withValues(alpha: 0.07),
              blurRadius: 20,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavPillItem(
                  index: 0,
                  currentIndex: _currentIndex,
                  activeIcon: Icons.map_rounded,
                  inactiveIcon: Icons.map_outlined,
                  label: 'Peta',
                  onTap: () => setState(() => _currentIndex = 0),
                ),
                _NavPillItem(
                  index: 1,
                  currentIndex: _currentIndex,
                  activeIcon: Icons.format_list_bulleted_rounded,
                  inactiveIcon: Icons.format_list_bulleted_outlined,
                  label: 'Daftar',
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                _NavPillItem(
                  index: 2,
                  currentIndex: _currentIndex,
                  activeIcon: Icons.info_rounded,
                  inactiveIcon: Icons.info_outline_rounded,
                  label: 'About',
                  onTap: () => setState(() => _currentIndex = 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final String label;
  final VoidCallback onTap;

  const _NavPillItem({
    required this.index,
    required this.currentIndex,
    required this.activeIcon,
    required this.inactiveIcon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == currentIndex;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.ultraSoftBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
            border: isSelected
                ? Border.all(color: AppTheme.softBlue, width: 1)
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isSelected ? activeIcon : inactiveIcon,
                size: 20,
                color: isSelected ? AppTheme.primaryBlue : AppTheme.textMuted,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? AppTheme.primaryBlue
                        : AppTheme.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}