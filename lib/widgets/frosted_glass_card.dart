import 'dart:ui';
import 'package:flutter/cupertino.dart';
import '../theme/colors.dart';

class FrostedGlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double? height;

  const FrostedGlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(28)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: width,
          height: height,
          padding: padding,
          decoration: AppColors.frostedGlassDecoration.copyWith(
            border: Border.all(color: AppColors.panelBorder, width: 1),
          ),
          child: child,
        ),
      ),
    );
  }
}
