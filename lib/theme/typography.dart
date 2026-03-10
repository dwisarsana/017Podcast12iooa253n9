import 'package:flutter/cupertino.dart';
import 'colors.dart';

class AppTypography {
  static const TextStyle heroTitle = TextStyle(
    fontFamily: '.SF Pro Display',
    fontSize: 34,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.37,
    color: AppColors.white,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: '.SF Pro Display',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.35,
    color: AppColors.white,
  );

  static const TextStyle title = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.38,
    color: AppColors.white,
  );

  static const TextStyle body = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.41,
    color: AppColors.lightText,
  );

  static const TextStyle bodySemibold = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.41,
    color: AppColors.white,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.08,
    color: AppColors.subtleText,
  );

  static const TextStyle captionProminent = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.08,
    color: AppColors.white,
  );

  static const TextStyle overline = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.06,
    color: AppColors.softCyan,
    textBaseline: TextBaseline.alphabetic,
  );
}
