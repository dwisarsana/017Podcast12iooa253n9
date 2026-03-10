import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return CupertinoPageScaffold(
      backgroundColor: AppColors.softStudioBlack,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.softStudioBlack.withValues(alpha: 0.8),
        border: const Border(bottom: BorderSide(color: AppColors.panelBorder)),
        middle: Text('Studio Controls', style: AppTypography.title),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          children: [
            _buildSectionHeader('Appearance Mode'),
            _buildSegmentedControl(
              context,
              ref,
              ['Creator Dark', 'Broadcast Light', 'Neon Podcast'],
              settings.appearanceMode,
              (val) => ref.read(settingsProvider.notifier).updateAppearanceMode(val),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader('Animation Level'),
            _buildSegmentedControl(
              context,
              ref,
              ['Subtle', 'Balanced', 'Dynamic'],
              settings.animationLevel,
              (val) => ref.read(settingsProvider.notifier).updateAnimationLevel(val),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader('System'),
            _buildToggleRow(
              'Haptic Feedback',
              settings.hapticsEnabled,
              (val) => ref.read(settingsProvider.notifier).toggleHaptics(val),
            ),
            const SizedBox(height: 48),

            CupertinoButton(
              color: CupertinoColors.destructiveRed.withValues(alpha: 0.1),
              child: Text('Reset All Data', style: AppTypography.bodySemibold.copyWith(color: CupertinoColors.destructiveRed)),
              onPressed: () => _showResetConfirmation(context, ref),
            ),
            const SizedBox(height: 80), // For bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: AppTypography.captionProminent.copyWith(color: AppColors.subtleText)),
    );
  }

  Widget _buildSegmentedControl(
      BuildContext context, WidgetRef ref, List<String> options, String currentValue, Function(String) onChanged) {
    final Map<String, Widget> children = {
      for (var option in options)
        option: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Text(
            option,
            style: AppTypography.captionProminent.copyWith(
              color: option == currentValue ? AppColors.white : AppColors.subtleText,
            ),
          ),
        ),
    };

    return SizedBox(
      width: double.infinity,
      child: CupertinoSlidingSegmentedControl<String>(
        backgroundColor: AppColors.creatorGraphite,
        thumbColor: AppColors.broadcastPurple,
        groupValue: currentValue,
        children: children,
        onValueChanged: (value) {
          if (value != null) {
            onChanged(value);
          }
        },
      ),
    );
  }

  Widget _buildToggleRow(String title, bool value, Function(bool) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.creatorGraphite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.panelBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTypography.body),
          CupertinoSwitch(
            value: value,
            activeTrackColor: AppColors.broadcastPurple,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  void _showResetConfirmation(BuildContext context, WidgetRef ref) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: const Text('Reset All Data'),
          content: const Text('This will clear all saved studio designs and reset settings to default. This action cannot be undone.'),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: AppColors.white)),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                ref.read(sharedPreferencesServiceProvider).clearAll();
                ref.read(historyProvider.notifier).reload();
                Navigator.pop(context);
              },
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );
  }
}
