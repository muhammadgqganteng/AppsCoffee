import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/cart_item_card.dart';
import './widgets/empty_cart_widget.dart';
import './widgets/order_summary_widget.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({Key? key}) : super(key: key);

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  bool _isLoading = false;
  bool _isRefreshing = false;

  // Mock cart data
  List<Map<String, dynamic>> _cartItems = [
    {
      "id": 1,
      "name": "Cappuccino Premium",
      "image":
          "https://images.unsplash.com/photo-1534778101976-62847782c213?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "price": 45000.0,
      "quantity": 2,
      "size": "Large",
      "type": "Hot",
      "available": true,
    },
    {
      "id": 2,
      "name": "Latte Vanilla",
      "image":
          "https://images.unsplash.com/photo-1461023058943-07fcbe16d735?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "price": 42000.0,
      "quantity": 1,
      "size": "Medium",
      "type": "Iced",
      "available": true,
    },
    {
      "id": 3,
      "name": "Espresso Double Shot",
      "image":
          "https://images.unsplash.com/photo-1510707577719-ae7c14805e3a?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "price": 35000.0,
      "quantity": 1,
      "size": "Small",
      "type": "Hot",
      "available": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppTheme.backgroundDark : AppTheme.backgroundLight,
      appBar: _buildAppBar(context, isDark),
      body: _isLoading ? _buildLoadingState() : _buildBody(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    return AppBar(
      backgroundColor: isDark ? AppTheme.surfaceDark : AppTheme.surfaceLight,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: CustomIconWidget(
          iconName: 'arrow_back',
          color: isDark ? AppTheme.textPrimaryDark : AppTheme.textPrimaryLight,
          size: 6.w,
        ),
      ),
      title: Text(
        'Keranjang Belanja',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
      actions: [
        if (_cartItems.isNotEmpty)
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            icon: CustomIconWidget(
              iconName: 'more_vert',
              color:
                  isDark ? AppTheme.textPrimaryDark : AppTheme.textPrimaryLight,
              size: 6.w,
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'clear_all',
                child: Row(
                  children: [
                    Icon(Icons.clear_all),
                    SizedBox(width: 8),
                    Text('Kosongkan Keranjang'),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_cartItems.isEmpty) {
      return EmptyCartWidget(
        onStartShopping: () => Navigator.pushNamed(context, '/home-screen'),
      );
    }

    return Column(
      children: [
        // Cart Items List
        Expanded(
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            color: Theme.of(context).primaryColor,
            child: ListView.builder(
              padding: EdgeInsets.only(top: 2.h, bottom: 2.h),
              itemCount: _cartItems.length,
              itemBuilder: (context, index) {
                final item = _cartItems[index];
                return CartItemCard(
                  item: item,
                  onIncrease: () => _increaseQuantity(index),
                  onDecrease: () => _decreaseQuantity(index),
                  onDelete: () => _removeItem(index),
                );
              },
            ),
          ),
        ),

        // Order Summary
        OrderSummaryWidget(
          subtotal: _calculateSubtotal(),
          tax: _calculateTax(),
          total: _calculateTotal(),
          isCheckoutEnabled: _cartItems.isNotEmpty,
          onCheckout: _handleCheckout,
          onContinueShopping: () =>
              Navigator.pushNamed(context, '/home-screen'),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  void _increaseQuantity(int index) {
    setState(() {
      _cartItems[index]['quantity'] =
          (_cartItems[index]['quantity'] as int) + 1;
    });
  }

  void _decreaseQuantity(int index) {
    final currentQuantity = _cartItems[index]['quantity'] as int;
    if (currentQuantity > 1) {
      setState(() {
        _cartItems[index]['quantity'] = currentQuantity - 1;
      });
    }
  }

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item berhasil dihapus dari keranjang'),
        action: SnackBarAction(
          label: 'Batal',
          onPressed: () {
            // Implement undo functionality if needed
          },
        ),
      ),
    );
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'clear_all':
        _showClearAllConfirmation();
        break;
    }
  }

  void _showClearAllConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return AlertDialog(
          backgroundColor: isDark ? AppTheme.dialogDark : AppTheme.dialogLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Kosongkan Keranjang',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Text(
            'Apakah Anda yakin ingin menghapus semua item dari keranjang?',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Batal',
                style: TextStyle(
                  color: isDark
                      ? AppTheme.textSecondaryDark
                      : AppTheme.textSecondaryLight,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _clearAllItems();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.errorLight,
                foregroundColor: Colors.white,
              ),
              child: const Text('Hapus Semua'),
            ),
          ],
        );
      },
    );
  }

  void _clearAllItems() {
    setState(() {
      _cartItems.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Semua item berhasil dihapus dari keranjang'),
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call to refresh cart data
    await Future.delayed(const Duration(seconds: 1));

    // Check item availability and update prices
    for (var item in _cartItems) {
      // Simulate price or availability changes
      if ((item['id'] as int) == 2) {
        item['price'] = 43000.0; // Price update example
      }
    }

    setState(() {
      _isRefreshing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Keranjang berhasil diperbarui'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _handleCheckout() {
    if (_cartItems.isEmpty) return;

    // Show checkout confirmation
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return AlertDialog(
          backgroundColor: isDark ? AppTheme.dialogDark : AppTheme.dialogLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              CustomIconWidget(
                iconName: 'payment',
                color: isDark ? AppTheme.primaryDark : AppTheme.primaryLight,
                size: 6.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Konfirmasi Checkout',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Pembayaran:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 1.h),
              Text(
                'Rp ${_formatPrice(_calculateTotal())}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color:
                          isDark ? AppTheme.primaryDark : AppTheme.primaryLight,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Lanjutkan ke pembayaran?',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Batal',
                style: TextStyle(
                  color: isDark
                      ? AppTheme.textSecondaryDark
                      : AppTheme.textSecondaryLight,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _processCheckout();
              },
              child: const Text('Lanjutkan'),
            ),
          ],
        );
      },
    );
  }

  void _processCheckout() {
    // Simulate checkout process
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
        _cartItems.clear(); // Clear cart after successful checkout
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Pesanan berhasil diproses! Terima kasih.'),
          backgroundColor: AppTheme.successLight,
          duration: const Duration(seconds: 3),
        ),
      );
    });
  }

  double _calculateSubtotal() {
    return _cartItems.fold(0.0, (sum, item) {
      return sum + ((item['price'] as double) * (item['quantity'] as int));
    });
  }

  double _calculateTax() {
    return _calculateSubtotal() * 0.11; // 11% tax
  }

  double _calculateTotal() {
    return _calculateSubtotal() + _calculateTax();
  }

  String _formatPrice(double price) {
    return price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }
}
