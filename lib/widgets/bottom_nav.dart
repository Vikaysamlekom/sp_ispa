import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/core/theme.dart';

/// Bottom nav 3 tab: Beranda, Konsultasi, Tentang.
class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.index});

  /// 0 = Beranda, 1 = Konsultasi, 2 = Tentang.
  final int index;

  static const List<String> _rute = <String>['/', '/konsultasi', '/tentang'];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
          selectedIndex: index < 0 || index > 2 ? 0 : index,
          backgroundColor: AppColors.glass,
          surfaceTintColor: Colors.transparent,
          indicatorColor: AppColors.accent.withValues(alpha: 0.12),
          elevation: 0,
          height: 76,
          destinations: const <NavigationDestination>[
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: AppColors.secondary),
              selectedIcon: Icon(Icons.home, color: AppColors.accent),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.medical_services_outlined,
                  color: AppColors.secondary),
              selectedIcon:
                  Icon(Icons.medical_services, color: AppColors.accent),
              label: 'Konsultasi',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline, color: AppColors.secondary),
              selectedIcon: Icon(Icons.info, color: AppColors.accent),
              label: 'Tentang',
            ),
          ],
          onDestinationSelected: (int i) => context.go(_rute[i]),
    );
  }
}
