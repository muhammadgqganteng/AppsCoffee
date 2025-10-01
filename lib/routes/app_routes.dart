import 'package:flutter/material.dart';
import '../presentation/product-detail-screen/product_detail_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/shopping_cart_screen/shopping_cart_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/register_screen/register_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String productDetail = '/product-detail-screen';
  static const String splash = '/splash-screen';
  static const String shoppingCart = '/shopping-cart-screen';
  static const String login = '/login-screen';
  static const String home = '/home-screen';
  static const String register = '/register-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    productDetail: (context) => const ProductDetailScreen(),
    splash: (context) => const SplashScreen(),
    shoppingCart: (context) => const ShoppingCartScreen(),
    login: (context) => const LoginScreen(),
    home: (context) => const HomeScreen(),
    register: (context) => const RegisterScreen(),
    // TODO: Add your other routes here
  };
}
