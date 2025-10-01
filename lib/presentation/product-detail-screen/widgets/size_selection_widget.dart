import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class SizeSelectionWidget extends StatefulWidget {
  final List<Map<String, dynamic>> sizes;
  final Function(Map<String, dynamic>) onSizeSelected;

  const SizeSelectionWidget({
    Key? key,
    required this.sizes,
    required this.onSizeSelected,
  }) : super(key: key);

  @override
  State<SizeSelectionWidget> createState() => _SizeSelectionWidgetState();
}

class _SizeSelectionWidgetState extends State<SizeSelectionWidget> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Notify parent of initial selection
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onSizeSelected(widget.sizes[_selectedIndex]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pilih Ukuran',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 1.5.h),
          Row(
            children: List.generate(
              widget.sizes.length,
              (index) => Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                    widget.onSizeSelected(widget.sizes[index]);
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                        right: index < widget.sizes.length - 1 ? 2.w : 0),
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    decoration: BoxDecoration(
                      color: _selectedIndex == index
                          ? AppTheme.lightTheme.primaryColor
                          : Colors.transparent,
                      border: Border.all(
                        color: _selectedIndex == index
                            ? AppTheme.lightTheme.primaryColor
                            : Colors.grey[300]!,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: Column(
                      children: [
                        Text(
                          widget.sizes[index]['name'] as String,
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: _selectedIndex == index
                                ? Colors.white
                                : AppTheme.lightTheme.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '+Rp ${widget.sizes[index]['additionalPrice']?.toString() ?? '0'}',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: _selectedIndex == index
                                ? Colors.white.withValues(alpha: 0.8)
                                : Colors.grey[600],
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
