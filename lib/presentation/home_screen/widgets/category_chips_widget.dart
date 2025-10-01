import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/api_service.dart';

class CategoryChipsWidget extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CategoryChipsWidget({
    super.key,
    required this.onCategorySelected,
  });

  @override
  State<CategoryChipsWidget> createState() => _CategoryChipsWidgetState();
}

class _CategoryChipsWidgetState extends State<CategoryChipsWidget> {
  String _selectedCategory = "Semua";
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _categories = [
    {
      "id": "all",
      "name": "Semua",
      "icon": "coffee",
      "color": Color(0xFF8B4513),
    },
    {
      "id": "latte",
      "name": "Latte",
      "icon": "local_cafe",
      "color": Color(0xFFD2B48C),
    },
    {
      "id": "cappuccino",
      "name": "Cappuccino",
      "icon": "coffee_maker",
      "color": Color(0xFF654321),
    },
    {
      "id": "espresso",
      "name": "Espresso",
      "icon": "coffee",
      "color": Color(0xFF8B4513),
    },
    {
      "id": "americano",
      "name": "Americano",
      "icon": "local_drink",
      "color": Color(0xFFBC9A6A),
    },
    {
      "id": "macchiato",
      "name": "Macchiato",
      "icon": "emoji_food_beverage",
      "color": Color(0xFF654321),
    },
  ];

  void _selectCategory(String categoryName) {
    setState(() {
      _selectedCategory = categoryName;
    });
    widget.onCategorySelected(categoryName);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6.h,
      margin: EdgeInsets.symmetric(vertical: 1.h),
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category["name"];

          return GestureDetector(
            onTap: () => _selectCategory(category["name"] as String),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin: EdgeInsets.only(right: 3.w),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.lightTheme.primaryColor
                    : AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.lightTheme.primaryColor
                      : AppTheme.lightTheme.dividerColor,
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppTheme.lightTheme.primaryColor
                              .withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomIconWidget(
                    iconName: category["icon"] as String,
                    color: isSelected
                        ? Colors.white
                        : AppTheme.lightTheme.primaryColor,
                    size: 18,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    category["name"] as String,
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: isSelected
                          ? Colors.white
                          : AppTheme.lightTheme.primaryColor,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
