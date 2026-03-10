import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../models/podcast_project.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);

    return CupertinoPageScaffold(
      backgroundColor: AppColors.softStudioBlack,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.softStudioBlack.withValues(alpha: 0.8),
        border: const Border(bottom: BorderSide(color: AppColors.panelBorder)),
        middle: Text('Studio Archive', style: AppTypography.title),
      ),
      child: SafeArea(
        child: history.isEmpty
            ? _buildEmptyState()
            : _buildHistoryList(history, ref),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(CupertinoIcons.square_stack_3d_up_slash, size: 64, color: AppColors.subtleText),
          const SizedBox(height: 16),
          Text('No Studios Yet', style: AppTypography.headline),
          const SizedBox(height: 8),
          Text('Design your first broadcast space.', style: AppTypography.body),
        ],
      ),
    );
  }

  Widget _buildHistoryList(List<PodcastProject> history, WidgetRef ref) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 80, left: 20, right: 20),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final project = history[index];
        return _buildHistoryCard(project, context, ref);
      },
    );
  }

  Widget _buildHistoryCard(PodcastProject project, BuildContext context, WidgetRef ref) {
    return Dismissible(
      key: Key(project.id),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        ref.read(historyProvider.notifier).removeProject(project.id);
      },
      background: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: CupertinoColors.destructiveRed,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.centerRight,
        child: const Icon(CupertinoIcons.delete, color: AppColors.white),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColors.creatorGraphite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.panelBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.broadcastPurple.withValues(alpha: 0.2),
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                image: const DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/100/1E242B/8B6BFF?text=Studio'),
                  fit: BoxFit.cover,
                ),
              ),
              child: const Icon(CupertinoIcons.mic_solid, color: AppColors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(project.title, style: AppTypography.bodySemibold),
                  const SizedBox(height: 4),
                  Text(project.type, style: AppTypography.caption),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(CupertinoIcons.star_fill, size: 12, color: AppColors.podcastOrange),
                      const SizedBox(width: 4),
                      Text('${project.qualityScore.toInt()}/100', style: AppTypography.overline.copyWith(color: AppColors.podcastOrange)),
                      const SizedBox(width: 12),
                      Text(
                        '${project.lastModified.day}/${project.lastModified.month}/${project.lastModified.year}',
                        style: AppTypography.caption,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
