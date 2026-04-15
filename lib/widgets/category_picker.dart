import 'package:flutter/material.dart';
import 'package:to_do/models/category.dart';

class CategoryPicker extends StatelessWidget {
  const CategoryPicker({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
    this.showNoCategoryOption = true,
  });

  final List<Category> categories;
  final String? selectedCategoryId;
  final Function(String?) onCategorySelected;
  final bool showNoCategoryOption;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // Use fallback strings - localization will be generated later
    const categoryLabel = 'Category';
    const noCategoryLabel = 'No Category';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          categoryLabel,
          style: TextStyle(
            fontSize: 17,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // No Category option
            if (showNoCategoryOption) ...[
              _buildCategoryChip(
                context: context,
                id: null,
                name: noCategoryLabel,
                color: Colors.grey,
                icon: Icons.label_off_outlined,
                isSelected: selectedCategoryId == null,
                isDark: isDark,
              ),
            ],
            // Category chips
            ...categories.map((category) {
              return _buildCategoryChip(
                context: context,
                id: category.id,
                name: category.name,
                color: category.color,
                icon: category.icon,
                isSelected: category.id == selectedCategoryId,
                isDark: isDark,
              );
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryChip({
    required BuildContext context,
    required String? id,
    required String name,
    required Color color,
    required IconData icon,
    required bool isSelected,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: () => onCategorySelected(id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withOpacity(isDark ? 0.15 : 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : color.withValues(alpha: 0.5),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.white : color),
            const SizedBox(width: 6),
            Text(
              name,
              style: TextStyle(
                color: isSelected ? Colors.white : color,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
