# TODO: Fix Flutter Errors

## Critical Errors to Fix
- [x] Replace all `withValues(alpha: x)` with `withOpacity(x)` in all files (6 occurrences fixed in banner_carousel_widget.dart)
- [ ] Fix remaining 22 occurrences in other files

### Files to fix:
- [ ] lib/presentation/splash_screen/splash_screen.dart (4 occurrences)
- [ ] lib/presentation/shopping_cart_screen/widgets/empty_cart_widget.dart (1 occurrence)
- [ ] lib/presentation/register_screen/widgets/register_button_widget.dart (3 occurrences)
- [ ] lib/presentation/login_screen/login_screen.dart (3 occurrences)
- [ ] lib/presentation/product-detail-screen/widgets/size_selection_widget.dart (1 occurrence)
- [ ] lib/presentation/product-detail-screen/widgets/related_products_widget.dart (1 occurrence)
- [ ] lib/presentation/home_screen/home_screen.dart (2 occurrences)
- [ ] lib/presentation/home_screen/widgets/category_chips_widget.dart (1 occurrence)
- [ ] lib/presentation/product-detail-screen/widgets/product_image_gallery.dart (4 occurrences)
- [ ] lib/presentation/home_screen/widgets/coffee_card_widget.dart (2 occurrences)
- [ ] lib/presentation/product-detail-screen/widgets/action_buttons_widget.dart (1 occurrence)

## After fixes:
- [ ] Run flutter analyze again to check for remaining errors
- [ ] Test the app on physical device
