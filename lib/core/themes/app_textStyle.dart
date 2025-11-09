import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyle {
  AppTextStyle._();

  static const TextStyle H1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    fontFamily: "Figtree",
    color: AppColors.wihte,
  );
  static const TextStyle H2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    fontFamily: "Figtree",
    color: AppColors.wihte
  );
  static const TextStyle H6 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    fontFamily: "Figtree",
    color: AppColors.wihte
  );
  static const TextStyle text = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: "Figtree",
    color: AppColors.wihte
  );
}
