import 'package:flutter/material.dart';
import '../state/view_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'buttons.dart';

/// Renders a [ViewState] with consistent loading / empty / error visuals.
class StateView<T> extends StatelessWidget {
  const StateView({
    super.key,
    required this.state,
    required this.builder,
    this.emptyMessage = 'Nothing here yet.',
    this.onRetry,
  });

  final ViewState<T> state;
  final Widget Function(T value) builder;
  final String emptyMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return state.when(
      idle: () => const SizedBox.shrink(),
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
      ),
      data: builder,
      empty: () => _Message(icon: Icons.inbox_outlined, message: emptyMessage),
      error: (message) => _Message(
        icon: Icons.error_outline,
        message: message,
        color: AppColors.error,
        onRetry: onRetry,
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.message,
    this.color = AppColors.onSurfaceVariant,
    this.onRetry,
  });

  final IconData icon;
  final String message;
  final Color color;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: color),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            GhostButton(label: 'Retry', icon: Icons.refresh, expand: false, onPressed: onRetry),
          ],
        ],
      ),
    );
  }
}
