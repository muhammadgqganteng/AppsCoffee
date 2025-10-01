import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class TermsCheckboxWidget extends StatelessWidget {
  final bool isAccepted;
  final ValueChanged<bool?> onChanged;
  final bool isEnabled;

  const TermsCheckboxWidget({
    super.key,
    required this.isAccepted,
    required this.onChanged,
    required this.isEnabled,
  });

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Syarat dan Ketentuan',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Dengan mendaftar di Coffee Shop, Anda menyetujui:',
                  style: AppTheme.lightTheme.textTheme.bodyMedium,
                ),
                SizedBox(height: 2.h),
                Text(
                  '1. Penggunaan Aplikasi',
                  style: AppTheme.lightTheme.textTheme.titleSmall,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Aplikasi ini digunakan untuk memesan kopi dan produk terkait. Anda bertanggung jawab atas keakuratan informasi yang diberikan.',
                  style: AppTheme.lightTheme.textTheme.bodySmall,
                ),
                SizedBox(height: 2.h),
                Text(
                  '2. Privasi Data',
                  style: AppTheme.lightTheme.textTheme.titleSmall,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Data pribadi Anda akan dijaga kerahasiaannya dan hanya digunakan untuk keperluan layanan Coffee Shop.',
                  style: AppTheme.lightTheme.textTheme.bodySmall,
                ),
                SizedBox(height: 2.h),
                Text(
                  '3. Pembayaran',
                  style: AppTheme.lightTheme.textTheme.titleSmall,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Semua transaksi pembayaran dilakukan melalui sistem yang aman. Anda bertanggung jawab atas keakuratan informasi pembayaran.',
                  style: AppTheme.lightTheme.textTheme.bodySmall,
                ),
                SizedBox(height: 2.h),
                Text(
                  '4. Kebijakan Pengembalian',
                  style: AppTheme.lightTheme.textTheme.titleSmall,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Produk yang sudah dipesan tidak dapat dibatalkan kecuali dalam kondisi tertentu yang telah ditentukan.',
                  style: AppTheme.lightTheme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Tutup',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 6.w,
          height: 6.w,
          child: Checkbox(
            value: isAccepted,
            onChanged: isEnabled ? onChanged : null,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                height: 1.4,
              ),
              children: [
                TextSpan(
                  text: 'Saya menyetujui ',
                ),
                TextSpan(
                  text: 'Syarat dan Ketentuan',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w500,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => _showTermsDialog(context),
                ),
                TextSpan(
                  text: ' yang berlaku di Coffee Shop.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
