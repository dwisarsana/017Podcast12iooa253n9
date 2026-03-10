import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../widgets/broadcast_button.dart';
import '../../widgets/frosted_glass_card.dart';
import '../../widgets/recording_indicator.dart';

class ProductionScreen extends ConsumerStatefulWidget {
  const ProductionScreen({super.key});

  @override
  ConsumerState<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends ConsumerState<ProductionScreen> {
  bool _isSimulating = false;
  double _lightIntensity = 0.5;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.softStudioBlack,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.softStudioBlack.withValues(alpha: 0.8),
        border: const Border(bottom: BorderSide(color: AppColors.panelBorder)),
        middle: Text('Studio Builder', style: AppTypography.title),
        trailing: const RecordingIndicator(isRecording: false, label: 'STANDBY'),
      ),
      child: _isSimulating ? _buildSimulationSequence() : _buildWorkspace(),
    );
  }

  Widget _buildWorkspace() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          _buildSectionTitle('1. Room Canvas'),
          _buildUploadContainer(),
          const SizedBox(height: 32),

          _buildSectionTitle('2. Blueprint Layout'),
          _buildBlueprintGrid(),
          const SizedBox(height: 32),

          _buildSectionTitle('3. Mic & Host Setup'),
          _buildSelectionChips(['Broadcast Mic', 'Dynamic Mic', 'Condenser Mic']),
          const SizedBox(height: 12),
          _buildSelectionChips(['Solo Desk', 'Two-Host Table', 'Roundtable']),
          const SizedBox(height: 32),

          _buildSectionTitle('4. Camera Setup'),
          _buildCameraFrames(),
          const SizedBox(height: 32),

          _buildSectionTitle('5. Background & Decor'),
          _buildDecorOptions(),
          const SizedBox(height: 32),

          _buildSectionTitle('6. Lighting Mood'),
          _buildLightingControls(),
          const SizedBox(height: 32),

          _buildSectionTitle('7. Before & After Comparison'),
          _buildComparisonSwipe(),
          const SizedBox(height: 32),

          _buildSectionTitle('8. Finalize'),
          BroadcastButton(
            label: 'Simulate Broadcast',
            icon: CupertinoIcons.play_circle_fill,
            onPressed: () {
              setState(() => _isSimulating = true);
              Future.delayed(const Duration(seconds: 4), () {
                if (mounted) {
                  setState(() => _isSimulating = false);
                  _showFinalReviewDialog();
                }
              });
            },
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(title, style: AppTypography.title.copyWith(fontSize: 18)),
    );
  }

  Widget _buildUploadContainer() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.creatorGraphite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.panelBorder, width: 2),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(CupertinoIcons.camera_viewfinder, color: AppColors.subtleText, size: 48),
            const SizedBox(height: 16),
            Text('Upload your podcast space.', style: AppTypography.bodySemibold),
          ],
        ),
      ),
    );
  }

  Widget _buildBlueprintGrid() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.creatorGraphite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.broadcastPurple.withValues(alpha: 0.3)),
        image: const DecorationImage(
          image: NetworkImage('https://via.placeholder.com/150/1E242B/5FD4E6?text=Grid'),
          repeat: ImageRepeat.repeat,
          opacity: 0.1,
        ),
      ),
      child: const Center(
        child: Text('Interactive Layout Area\n(Drag & Drop Mock)', textAlign: TextAlign.center, style: AppTypography.caption),
      ),
    );
  }

  Widget _buildSelectionChips(List<String> options) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((opt) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: options.indexOf(opt) == 0 ? AppColors.broadcastPurple : AppColors.creatorGraphite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.panelBorder),
          ),
          child: Text(
            opt,
            style: AppTypography.captionProminent.copyWith(
              color: options.indexOf(opt) == 0 ? AppColors.white : AppColors.lightText,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCameraFrames() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.softCyan, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('Cam A', style: AppTypography.overline)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.subtleText, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('Cam B', style: AppTypography.overline)),
          ),
        ),
      ],
    );
  }

  Widget _buildDecorOptions() {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildDecorCard('LED Wall', CupertinoIcons.lightbulb),
          const SizedBox(width: 12),
          _buildDecorCard('Acoustic', CupertinoIcons.waveform),
          const SizedBox(width: 12),
          _buildDecorCard('Bookshelf', CupertinoIcons.book),
        ],
      ),
    );
  }

  Widget _buildDecorCard(String label, IconData icon) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: AppColors.creatorGraphite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.panelBorder),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.white),
          const SizedBox(height: 8),
          Text(label, style: AppTypography.caption),
        ],
      ),
    );
  }

  Widget _buildLightingControls() {
    return FrostedGlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Intensity', style: AppTypography.body),
              Text('${(_lightIntensity * 100).toInt()}%', style: AppTypography.bodySemibold),
            ],
          ),
          CupertinoSlider(
            value: _lightIntensity,
            activeColor: AppColors.podcastOrange,
            onChanged: (val) {
              setState(() => _lightIntensity = val);
            },
          ),
          const SizedBox(height: 12),
          _buildSelectionChips(['Warm', 'Cool', 'RGB']),
        ],
      ),
    );
  }

  Widget _buildComparisonSwipe() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.creatorGraphite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.panelBorder),
      ),
      child: const Center(
        child: Text('< Swipe to Reveal After >', style: AppTypography.bodySemibold),
      ),
    );
  }

  Widget _buildSimulationSequence() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const RecordingIndicator(isRecording: true, label: 'INITIALIZING'),
          const SizedBox(height: 32),
          Text('Preparing broadcast environment...', style: AppTypography.headline),
          const SizedBox(height: 48),
          const CupertinoActivityIndicator(radius: 20, color: AppColors.broadcastPurple),
        ],
      ),
    );
  }

  void _showFinalReviewDialog() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          title: Text('Studio Ready', style: AppTypography.headline),
          message: Column(
            children: [
              const SizedBox(height: 16),
              Text('Recording Quality Score: 95/100', style: AppTypography.bodySemibold),
              Text('Camera Coverage: Excellent', style: AppTypography.body),
            ],
          ),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(context),
              child: const Text('Save Studio Design', style: TextStyle(color: AppColors.broadcastPurple)),
            ),
            CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(context),
              child: const Text('Edit Again', style: TextStyle(color: AppColors.white)),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }
}
