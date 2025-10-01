import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/login_redirect_widget.dart';
import './widgets/register_button_widget.dart';
import './widgets/register_form_widget.dart';
import './widgets/terms_checkbox_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isTermsAccepted = false;
  bool _isLoading = false;

  // Mock registered users data
  final List<Map<String, dynamic>> _registeredUsers = [
    {
      "email": "admin@coffeeshop.com",
      "name": "Admin Coffee Shop",
      "password": "Admin123",
    },
    {
      "email": "user@example.com",
      "name": "John Doe",
      "password": "User123",
    },
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    });
  }

  void _onTermsChanged(bool? value) {
    setState(() {
      _isTermsAccepted = value ?? false;
    });
  }

  bool get _isFormValid {
    return _formKey.currentState?.validate() == true &&
        _isTermsAccepted &&
        _nameController.text.trim().isNotEmpty &&
        _emailController.text.trim().isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty;
  }

  Future<void> _handleRegister() async {
    if (!_isFormValid) {
      if (!_isTermsAccepted) {
        _showErrorMessage('Anda harus menyetujui syarat dan ketentuan');
      }
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // Check if email already exists
      final emailExists = _registeredUsers.any(
        (user) =>
            (user['email'] as String).toLowerCase() ==
            _emailController.text.trim().toLowerCase(),
      );

      if (emailExists) {
        _showErrorMessage('Email sudah terdaftar. Silakan gunakan email lain.');
        return;
      }

      // Simulate successful registration
      final newUser = {
        "email": _emailController.text.trim(),
        "name": _nameController.text.trim(),
        "password": _passwordController.text,
        "registeredAt": DateTime.now().toIso8601String(),
      };

      _registeredUsers.add(newUser);

      // Show success message
      _showSuccessMessage(
          'Pendaftaran berhasil! Selamat datang di Coffee Shop.');

      // Navigate to home screen after short delay
      await Future.delayed(const Duration(milliseconds: 1500));

      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-screen',
          (route) => false,
        );
      }
    } catch (e) {
      _showErrorMessage('Terjadi kesalahan. Silakan coba lagi.');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.error,
      textColor: AppTheme.lightTheme.colorScheme.onError,
      fontSize: 14.sp,
    );
  }

  void _showSuccessMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      fontSize: 14.sp,
    );
  }

  void _navigateToLogin() {
    Navigator.pushReplacementNamed(context, '/login-screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 6.w,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),

              // Header Section
              Center(
                child: Column(
                  children: [
                    // Coffee Shop Logo
                    Container(
                      width: 20.w,
                      height: 20.w,
                      decoration: BoxDecoration(
                        color: AppTheme.lightTheme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(4.w),
                      ),
                      child: CustomIconWidget(
                        iconName: 'local_cafe',
                        color: AppTheme.lightTheme.colorScheme.onPrimary,
                        size: 12.w,
                      ),
                    ),
                    SizedBox(height: 3.h),

                    Text(
                      'Daftar Akun Baru',
                      style: AppTheme.lightTheme.textTheme.headlineMedium
                          ?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 1.h),

                    Text(
                      'Bergabunglah dengan Coffee Shop dan nikmati\nkopi terbaik dengan mudah',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 4.h),

              // Registration Form
              RegisterFormWidget(
                formKey: _formKey,
                nameController: _nameController,
                emailController: _emailController,
                passwordController: _passwordController,
                confirmPasswordController: _confirmPasswordController,
                isPasswordVisible: _isPasswordVisible,
                isConfirmPasswordVisible: _isConfirmPasswordVisible,
                onPasswordVisibilityToggle: _togglePasswordVisibility,
                onConfirmPasswordVisibilityToggle:
                    _toggleConfirmPasswordVisibility,
                isLoading: _isLoading,
              ),

              SizedBox(height: 3.h),

              // Terms and Conditions
              TermsCheckboxWidget(
                isAccepted: _isTermsAccepted,
                onChanged: _onTermsChanged,
                isEnabled: !_isLoading,
              ),

              SizedBox(height: 4.h),

              // Register Button
              RegisterButtonWidget(
                onPressed: _handleRegister,
                isLoading: _isLoading,
                isEnabled: _isFormValid,
              ),

              SizedBox(height: 3.h),

              // Login Redirect
              LoginRedirectWidget(
                onLoginTap: _navigateToLogin,
              ),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }
}
