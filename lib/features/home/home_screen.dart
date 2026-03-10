import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../widgets/frosted_glass_card.dart';
import '../../models/podcast_project.dart';
import '../../widgets/broadcast_button.dart';
import '../../widgets/waveform_animation.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lastProject = ref.watch(lastProjectProvider);

    return CupertinoPageScaffold(
      backgroundColor: AppColors.softStudioBlack,
      child: CustomScrollView(
        slivers: [
          _buildHeader(),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildHeroCard(lastProject, context),
                const SizedBox(height: 32),
                _buildQuickActions(context),
                const SizedBox(height: 40),
                Text('Inspiration', style: AppTypography.headline),
                const SizedBox(height: 16),
                _buildInspirationCarousel(),
                const SizedBox(height: 80), // Padding for bottom nav
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _HeaderDelegate(),
    );
  }

  Widget _buildHeroCard(PodcastProject? lastProject, BuildContext context) {
    return FrostedGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('LAST PROJECT', style: AppTypography.overline),
              if (lastProject != null)
                Text(
                  'Score: ${lastProject.qualityScore.toInt()}/100',
                  style: AppTypography.captionProminent.copyWith(color: AppColors.softCyan),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            lastProject?.title ?? 'No Recent Studio',
            style: AppTypography.title,
          ),
          const SizedBox(height: 4),
          Text(
            lastProject?.type ?? 'Start building your first broadcast room.',
            style: AppTypography.body,
          ),
          const SizedBox(height: 24),
          BroadcastButton(
            label: lastProject != null ? 'Continue Designing' : 'Create First Studio',
            onPressed: () {
              // Usually would navigate or switch tab via provider/controller
              // For UI demonstration, this is visual
            },
            icon: CupertinoIcons.arrow_right_circle_fill,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            icon: CupertinoIcons.add,
            label: 'New Studio',
            onPressed: () {},
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _QuickActionButton(
            icon: CupertinoIcons.time,
            label: 'View History',
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildInspirationCarousel() {
    final List<Map<String, dynamic>> presets = [
      {
        'title': 'Solo Podcast',
        'icon': CupertinoIcons.mic_solid,
        'color': AppColors.broadcastPurple,
      },
      {
        'title': 'Two Host Set',
        'icon': CupertinoIcons.person_2_fill,
        'color': AppColors.podcastOrange,
      },
      {
        'title': 'Video Studio',
        'icon': CupertinoIcons.video_camera_solid,
        'color': AppColors.softCyan,
      },
      {
        'title': 'Roundtable',
        'icon': CupertinoIcons.person_3_fill,
        'color': AppColors.micIndicatorActive,
      },
    ];

    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: presets.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final preset = presets[index];
          return Container(
            width: 120,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.creatorGraphite,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.panelBorder),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.creatorGraphite,
                  preset['color'].withValues(alpha: 0.1),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  preset['icon'],
                  color: preset['color'],
                  size: 32,
                ),
                const SizedBox(height: 12),
                Text(
                  preset['title'],
                  style: AppTypography.captionProminent,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.creatorGraphite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.panelBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.white, size: 24),
            const SizedBox(height: 8),
            Text(label, style: AppTypography.captionProminent),
          ],
        ),
      ),
    );
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final progress = shrinkOffset / maxExtent;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.softStudioBlack.withValues(alpha: 0.9),
        border: Border(
          bottom: BorderSide(
            color: AppColors.panelBorder.withValues(alpha: progress),
            width: 1,
          ),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Opacity(
              opacity: 1 - progress,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.broadcastPurple.withValues(alpha: 0.2),
                      AppColors.softStudioBlack.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Podcast Studio', style: AppTypography.heroTitle),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Design your broadcast space.', style: AppTypography.body),
                      Opacity(
                        opacity: 1 - progress,
                        child: const WaveformAnimation(width: 40, height: 20),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 140.0;

  @override
  double get minExtent => 100.0;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => true;
}
