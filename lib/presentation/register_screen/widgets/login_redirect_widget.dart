import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class LoginRedirectWidget extends StatelessWidget {
  final VoidCallback onLoginTap;

  const LoginRedirectWidget({
    super.key,
    required this.onLoginTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            height: 1.4,
          ),
          children: [
            TextSpan(
              text: 'Sudah punya akun? ',
            ),
            TextSpan(
              text: 'Masuk di sini',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()..onTap = onLoginTap,
            ),
          ],
        ),
      ),
    );
  }
}
