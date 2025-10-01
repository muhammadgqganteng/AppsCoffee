import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class QuantitySelectorWidget extends StatefulWidget {
  final int initialQuantity;
  final Function(int) onQuantityChanged;

  const QuantitySelectorWidget({
    Key? key,
    this.initialQuantity = 1,
    required this.onQuantityChanged,
  }) : super(key: key);

  @override
  State<QuantitySelectorWidget> createState() => _QuantitySelectorWidgetState();
}

class _QuantitySelectorWidgetState extends State<QuantitySelectorWidget> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialQuantity;
  }

  void _updateQuantity(int newQuantity) {
    if (newQuantity >= 1 && newQuantity <= 99) {
      setState(() {
        _quantity = newQuantity;
      });
      widget.onQuantityChanged(_quantity);

      // Haptic feedback
      HapticFeedback.lightImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Jumlah',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 1.5.h),
          Row(
            children: [
              GestureDetector(
                onTap: () => _updateQuantity(_quantity - 1),
                child: Container(
                  width: 12.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: _quantity > 1
                        ? AppTheme.lightTheme.primaryColor
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                  child: Center(
                    child: CustomIconWidget(
                      iconName: 'remove',
                      color: _quantity > 1 ? Colors.white : Colors.grey[500]!,
                      size: 5.w,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Container(
                width: 20.w,
                height: 6.h,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey[300]!,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(2.w),
                ),
                child: Center(
                  child: Text(
                    _quantity.toString(),
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.lightTheme.primaryColor,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              GestureDetector(
                onTap: () => _updateQuantity(_quantity + 1),
                child: Container(
                  width: 12.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: _quantity < 99
                        ? AppTheme.lightTheme.primaryColor
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                  child: Center(
                    child: CustomIconWidget(
                      iconName: 'add',
                      color: _quantity < 99 ? Colors.white : Colors.grey[500]!,
                      size: 5.w,
                    ),
                  ),
                ),
              ),
              Spacer(),
              Text(
                'Stok: 50',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
