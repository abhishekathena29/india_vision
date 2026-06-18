import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Fixed top app bar: menu + "India Vision" wordmark + notification bell
/// (with a saffron unread dot).
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({
    super.key,
    this.hasUnreadNotifications = true,
    this.onMenu,
    this.onNotifications,
  });

  final bool hasUnreadNotifications;
  final VoidCallback? onMenu;
  final VoidCallback? onNotifications;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: const Border(
        bottom: BorderSide(color: AppColors.outlineVariant),
      ),
      leading: IconButton(
        icon: const Icon(Icons.menu, color: AppColors.primary),
        onPressed: onMenu,
      ),
      title: Text(
        'India Vision',
        style: AppTypography.headlineSmMobile.copyWith(color: AppColors.primary),
      ),
      titleSpacing: 0,
      actions: [
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
              onPressed: onNotifications,
            ),
            if (hasUnreadNotifications)
              const Positioned(
                top: 12,
                right: 12,
                child: CircleAvatar(radius: 4, backgroundColor: AppColors.secondary),
              ),
          ],
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}
