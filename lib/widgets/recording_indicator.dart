import 'package:flutter/cupertino.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class RecordingIndicator extends StatefulWidget {
  final bool isRecording;
  final String label;

  const RecordingIndicator({
    super.key,
    this.isRecording = true,
    this.label = 'REC',
  });

  @override
  State<RecordingIndicator> createState() => _RecordingIndicatorState();
}

class _RecordingIndicatorState extends State<RecordingIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _opacityAnim = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );

    if (widget.isRecording) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(RecordingIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRecording != oldWidget.isRecording) {
      if (widget.isRecording) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
        _controller.value = 1.0;
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.creatorGraphite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.panelBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _opacityAnim,
            builder: (context, child) {
              return Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.isRecording
                      ? AppColors.micIndicatorActive.withValues(alpha: _opacityAnim.value)
                      : AppColors.subtleText,
                  boxShadow: widget.isRecording
                      ? [
                          BoxShadow(
                            color: AppColors.micIndicatorActive.withValues(alpha: _opacityAnim.value * 0.5),
                            blurRadius: 8,
                            spreadRadius: 2,
                          )
                        ]
                      : null,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          Text(
            widget.label,
            style: AppTypography.captionProminent.copyWith(
              color: widget.isRecording ? AppColors.white : AppColors.subtleText,
            ),
          ),
        ],
      ),
    );
  }
}
