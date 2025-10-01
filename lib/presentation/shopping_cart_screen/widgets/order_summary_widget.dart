import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class OrderSummaryWidget extends StatelessWidget {
  final double subtotal;
  final double tax;
  final double total;
  final bool isCheckoutEnabled;
  final VoidCallback onCheckout;
  final VoidCallback onContinueShopping;

  const OrderSummaryWidget({
    Key? key,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.isCheckoutEnabled,
    required this.onCheckout,
    required this.onContinueShopping,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.surfaceDark : AppTheme.surfaceLight,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? AppTheme.shadowDark : AppTheme.shadowLight,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle Bar
              Container(
                width: 12.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.dividerDark : AppTheme.dividerLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 3.h),

              // Order Summary Title
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'receipt_long',
                    color:
                        isDark ? AppTheme.primaryDark : AppTheme.primaryLight,
                    size: 6.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Ringkasan Pesanan',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
              SizedBox(height: 3.h),

              // Price Breakdown
              _buildPriceRow(
                context,
                'Subtotal',
                subtotal,
                isDark,
                isSubtotal: true,
              ),
              SizedBox(height: 1.h),
              _buildPriceRow(
                context,
                'Pajak (11%)',
                tax,
                isDark,
              ),
              SizedBox(height: 1.h),

              // Divider
              Divider(
                color: isDark ? AppTheme.dividerDark : AppTheme.dividerLight,
                thickness: 1,
              ),
              SizedBox(height: 1.h),

              // Total
              _buildPriceRow(
                context,
                'Total',
                total,
                isDark,
                isTotal: true,
              ),
              SizedBox(height: 4.h),

              // Checkout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isCheckoutEnabled ? onCheckout : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCheckoutEnabled
                        ? (isDark
                            ? AppTheme.primaryDark
                            : AppTheme.primaryLight)
                        : (isDark
                            ? AppTheme.textDisabledDark
                            : AppTheme.textDisabledLight),
                    foregroundColor: isCheckoutEnabled
                        ? (isDark
                            ? AppTheme.onPrimaryDark
                            : AppTheme.onPrimaryLight)
                        : Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: isCheckoutEnabled ? 2 : 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'payment',
                        color: isCheckoutEnabled
                            ? (isDark
                                ? AppTheme.onPrimaryDark
                                : AppTheme.onPrimaryLight)
                            : Colors.white,
                        size: 5.w,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Checkout',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: isCheckoutEnabled
                                      ? (isDark
                                          ? AppTheme.onPrimaryDark
                                          : AppTheme.onPrimaryLight)
                                      : Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),

              // Continue Shopping Link
              TextButton(
                onPressed: onContinueShopping,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'arrow_back',
                      color:
                          isDark ? AppTheme.primaryDark : AppTheme.primaryLight,
                      size: 4.w,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      'Lanjut Belanja',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: isDark
                                ? AppTheme.primaryDark
                                : AppTheme.primaryLight,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    double amount,
    bool isDark, {
    bool isSubtotal = false,
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isTotal
                    ? (isDark
                        ? AppTheme.textPrimaryDark
                        : AppTheme.textPrimaryLight)
                    : (isDark
                        ? AppTheme.textSecondaryDark
                        : AppTheme.textSecondaryLight),
                fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
              ),
        ),
        Text(
          'Rp ${_formatPrice(amount)}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isTotal
                    ? (isDark ? AppTheme.primaryDark : AppTheme.primaryLight)
                    : (isDark
                        ? AppTheme.textPrimaryDark
                        : AppTheme.textPrimaryLight),
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
                fontSize: isTotal ? 16.sp : 14.sp,
              ),
        ),
      ],
    );
  }

  String _formatPrice(double price) {
    return price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }
}
