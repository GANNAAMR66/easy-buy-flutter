import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'input_style.dart';

class CategoryDropdown extends StatelessWidget {
  final bool isLoading;
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onChanged;

  const CategoryDropdown({
    super.key,
    required this.isLoading,
    required this.categories,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Category', style: TextStyle(color: AppColors.text)),
        SizedBox(height: 6),
        isLoading
            ? Center(child: CircularProgressIndicator())
            : DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: inputStyle(),
                items: categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
      ],
    );
  }
}
