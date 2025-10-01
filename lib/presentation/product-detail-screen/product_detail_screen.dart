import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/action_buttons_widget.dart';
import './widgets/product_image_gallery.dart';
import './widgets/product_info_section.dart';
import './widgets/quantity_selector_widget.dart';
import './widgets/related_products_widget.dart';
import './widgets/size_selection_widget.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Map<String, dynamic> _currentProduct;
  Map<String, dynamic>? _selectedSize;
  int _selectedQuantity = 1;
  int _cartItemCount = 0;

  // Mock product data
  final Map<String, dynamic> _productData = {
    "id": 1,
    "name": "Kopi Arabica Premium Aceh",
    "description":
        """Kopi Arabica Premium dari dataran tinggi Aceh dengan cita rasa yang khas dan aroma yang menggugah selera. Dipetik langsung dari kebun kopi terbaik di Gayo Highland dengan ketinggian 1200-1500 mdpl. 

Proses pengolahan menggunakan metode semi-washed yang menghasilkan kopi dengan body yang medium, acidity yang seimbang, dan aftertaste yang panjang. Cocok untuk berbagai metode seduh seperti V60, French Press, atau espresso.

Kopi ini memiliki notes rasa cokelat, karamel, dan sedikit hint buah-buahan tropis yang memberikan pengalaman minum kopi yang tak terlupakan.""",
    "price": 85000,
    "rating": 4.8,
    "reviewCount": 127,
    "images": [
      "https://images.unsplash.com/photo-1447933601403-0c6688de566e?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "https://images.unsplash.com/photo-1559056199-641a0ac8b55e?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "https://images.unsplash.com/photo-1509042239860-f550ce710b93?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    ],
    "sizes": [
      {"name": "Small", "size": "100g", "additionalPrice": 0},
      {"name": "Medium", "size": "250g", "additionalPrice": 25000},
      {"name": "Large", "size": "500g", "additionalPrice": 45000},
    ],
  };

  final List<Map<String, dynamic>> _relatedProducts = [
    {
      "id": 2,
      "name": "Kopi Robusta Lampung",
      "price": 65000,
      "rating": 4.5,
      "image":
          "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
    {
      "id": 3,
      "name": "Kopi Luwak Authentic",
      "price": 250000,
      "rating": 4.9,
      "image":
          "https://images.unsplash.com/photo-1442512595331-e89e73853f31?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
    {
      "id": 4,
      "name": "Kopi Toraja Highland",
      "price": 95000,
      "rating": 4.7,
      "image":
          "https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
    {
      "id": 5,
      "name": "Kopi Java Preanger",
      "price": 75000,
      "rating": 4.6,
      "image":
          "https://images.unsplash.com/photo-1497935586351-b67a49e012bf?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
  ];

  @override
  void initState() {
    super.initState();
    _currentProduct = Map<String, dynamic>.from(_productData);
    _selectedSize = (_currentProduct['sizes'] as List)[0];
  }

  void _onSizeSelected(Map<String, dynamic> size) {
    setState(() {
      _selectedSize = size;
      _updateProductPrice();
    });
  }

  void _onQuantityChanged(int quantity) {
    setState(() {
      _selectedQuantity = quantity;
    });
  }

  void _updateProductPrice() {
    if (_selectedSize != null) {
      final basePrice = _productData['price'] as int;
      final additionalPrice = _selectedSize!['additionalPrice'] as int;
      setState(() {
        _currentProduct['price'] = basePrice + additionalPrice;
      });
    }
  }

  void _onAddToCart() {
    setState(() {
      _cartItemCount += _selectedQuantity;
    });
  }

  void _onBuyNow() {
    // Navigate to checkout or cart screen
    Navigator.pushNamed(context, '/shopping-cart-screen');
  }

  void _onRelatedProductTap(Map<String, dynamic> product) {
    // Navigate to another product detail screen
    Navigator.pushNamed(context, '/product-detail-screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: ProductImageGallery(
                  images: (_currentProduct['images'] as List).cast<String>(),
                  heroTag: 'product_${_currentProduct['id']}',
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(6.w),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 2.h),
                      ProductInfoSection(product: _currentProduct),
                      SizedBox(height: 2.h),
                      Divider(
                        color: Colors.grey[200],
                        thickness: 1,
                        indent: 4.w,
                        endIndent: 4.w,
                      ),
                      SizedBox(height: 2.h),
                      SizeSelectionWidget(
                        sizes: (_currentProduct['sizes'] as List)
                            .cast<Map<String, dynamic>>(),
                        onSizeSelected: _onSizeSelected,
                      ),
                      SizedBox(height: 3.h),
                      QuantitySelectorWidget(
                        initialQuantity: _selectedQuantity,
                        onQuantityChanged: _onQuantityChanged,
                      ),
                      SizedBox(height: 4.h),
                      RelatedProductsWidget(
                        relatedProducts: _relatedProducts,
                        onProductTap: _onRelatedProductTap,
                      ),
                      SizedBox(height: 20.h), // Space for bottom buttons
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ActionButtonsWidget(
              onAddToCart: _onAddToCart,
              onBuyNow: _onBuyNow,
            ),
          ),
          if (_cartItemCount > 0)
            Positioned(
              top: 6.h,
              right: 16.w,
              child: Container(
                width: 6.w,
                height: 3.h,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(3.w),
                ),
                child: Center(
                  child: Text(
                    _cartItemCount.toString(),
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10.sp,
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
