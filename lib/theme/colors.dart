import 'package:flutter/cupertino.dart';

class AppColors {
  // Core Broadcast Colors
  static const Color softStudioBlack = Color(0xFF13161A);
  static const Color creatorGraphite = Color(0xFF1E242B);
  static const Color broadcastPurple = Color(0xFF8B6BFF);
  static const Color podcastOrange = Color(0xFFFF9E5C);
  static const Color softCyan = Color(0xFF5FD4E6);

  // Utility Colors
  static const Color white = CupertinoColors.white;
  static const Color lightText = Color(0xFFE0E0E0);
  static const Color subtleText = Color(0xFF8A94A6);
  static const Color frostedGlass = Color(0x33FFFFFF);
  static const Color frostedGlassDark = Color(0x33000000);

  // Accents
  static const Color micIndicatorActive = CupertinoColors.destructiveRed;
  static const Color panelBorder = Color(0x1AFFFFFF);

  static const BoxDecoration frostedGlassDecoration = BoxDecoration(
    color: frostedGlass,
    borderRadius: BorderRadius.all(Radius.circular(28)),
  );
}
