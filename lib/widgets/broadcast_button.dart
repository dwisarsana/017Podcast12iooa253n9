import 'package:flutter/cupertino.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class BroadcastButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isPrimary;
  final bool isLoading;

  const BroadcastButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isPrimary = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: isLoading ? null : onPressed,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.broadcastPurple : AppColors.creatorGraphite,
          borderRadius: BorderRadius.circular(28),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: AppColors.broadcastPurple.withValues(alpha: 0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
          border: isPrimary ? null : Border.all(color: AppColors.panelBorder, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const CupertinoActivityIndicator(color: AppColors.white)
            else ...[
              if (icon != null) ...[
                Icon(icon, color: AppColors.white, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: AppTypography.bodySemibold,
              ),
            ]
          ],
        ),
      ),
    );
  }
}
