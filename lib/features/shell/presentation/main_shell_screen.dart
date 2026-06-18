import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../documents/presentation/documents_screen.dart';
import '../../home/presentation/home_screen.dart';
import '../../schemes/presentation/schemes_screen.dart';
import '../../support_room/presentation/support_room_screen.dart';
import '../providers/nav_provider.dart';
import 'more_screen.dart';

/// Hosts the five bottom-nav destinations in an [IndexedStack] so each tab
/// retains its scroll position and provider state.
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  static const _tabs = <Widget>[
    HomeScreen(),
    SchemesScreen(),
    SupportRoomScreen(),
    DocumentsScreen(),
    MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final index = context.watch<NavProvider>().index;
    return Scaffold(
      appBar: AppTopBar(
        onMenu: () => context.read<NavProvider>().select(4),
        onNotifications: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No new notifications')),
        ),
      ),
      body: IndexedStack(index: index, children: _tabs),
      bottomNavigationBar: AppBottomNav(
        currentIndex: index,
        onSelected: context.read<NavProvider>().select,
      ),
      floatingActionButton: index == 0
          ? FloatingActionButton(
              backgroundColor: AppColors.secondary,
              foregroundColor: AppColors.onSecondary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Quick action')),
              ),
              child: const Icon(Icons.add, size: 28),
            )
          : null,
    );
  }
}
