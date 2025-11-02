import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:spa_project/theme/app_colors.dart';


class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  void _onTap(BuildContext context, int index) {
    HapticFeedback.selectionClick();
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => _onTap(context, index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        selectedLabelStyle: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: theme.textTheme.bodySmall,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg_images/house.svg', height: 24, width: 24),
            activeIcon: SvgPicture.asset('assets/svg_images/house.svg', height: 24, width: 24, colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg_images/calendar_dot.svg', height: 24, width: 24),
            activeIcon: SvgPicture.asset('assets/svg_images/calendar_dot.svg', height: 24, width: 24, colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
            label: 'Абонемент',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg_images/qr_code.svg', height: 24, width: 24),
            activeIcon: SvgPicture.asset('assets/svg_images/qr_code.svg', height: 24, width: 24, colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
            label: 'QR',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg_images/note_pencil.svg', height: 24, width: 24),
            activeIcon: SvgPicture.asset('assets/svg_images/note_pencil.svg', height: 24, width: 24, colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
            label: 'Бронь',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg_images/user.svg', height: 24, width: 24),
            activeIcon: SvgPicture.asset('assets/svg_images/user.svg', height: 24, width: 24, colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
