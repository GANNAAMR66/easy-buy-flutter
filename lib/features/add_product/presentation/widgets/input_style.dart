import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

// The shared look of the text fields and the dropdown
InputDecoration inputStyle({String? hintText}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: AppColors.border),
  );
  final focusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: AppColors.focusedBorder),
  );

  return InputDecoration(
    hintText: hintText,
    hintStyle: TextStyle(color: AppColors.hint),
    filled: true,
    fillColor: AppColors.white,
    enabledBorder: border,
    focusedBorder: focusedBorder,
  );
}
