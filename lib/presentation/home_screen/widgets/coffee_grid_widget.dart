import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/api_service.dart';
import './coffee_card_widget.dart';

class CoffeeGridWidget extends StatefulWidget {
  final String selectedCategory;
  final bool isGridView;

  const CoffeeGridWidget({
    super.key,
    required this.selectedCategory,
    required this.isGridView,
  });

  @override
  State<CoffeeGridWidget> createState() => _CoffeeGridWidgetState();
}

class _CoffeeGridWidgetState extends State<CoffeeGridWidget> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  int _currentPage = 1;
  final int _itemsPerPage = 10;

  late Future<List<Map<String, dynamic>>> _coffeesFuture;

  @override
  void initState() {
    super.initState();
    _coffeesFuture = ApiService.fetchCoffees();
    _scrollController.addListener(_onScroll);
  }

  List<Map<String, dynamic>> _filterCoffees(
      List<Map<String, dynamic>> allCoffees) {
    if (widget.selectedCategory == "Semua") {
      return allCoffees;
    }
    return allCoffees
        .where((coffee) =>
            coffee["category"] == widget.selectedCategory.toLowerCase())
        .toList();
  }

  List<Map<String, dynamic>> _getDisplayedCoffees(
      List<Map<String, dynamic>> filteredCoffees) {
    final endIndex =
        (_currentPage * _itemsPerPage).clamp(0, filteredCoffees.length);
    return filteredCoffees.take(endIndex).toList();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Disabled for API
  }

  Future<void> _loadMoreItems() async {
    // Disabled for API
  }

  void _showQuickActions(Map<String, dynamic> coffee) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.dividerColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'add_shopping_cart',
                color: AppTheme.lightTheme.primaryColor,
                size: 24,
              ),
              title: Text(
                'Tambah ke Keranjang',
                style: AppTheme.lightTheme.textTheme.titleMedium,
              ),
              onTap: () {
                Navigator.pop(context);
                // Add to cart logic
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'visibility',
                color: AppTheme.lightTheme.primaryColor,
                size: 24,
              ),
              title: Text(
                'Lihat Detail',
                style: AppTheme.lightTheme.textTheme.titleMedium,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/product-detail-screen');
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonCard() {
    return Container(
      margin: EdgeInsets.all(2.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.all(3.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 2.h,
                    width: 70.w,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Container(
                    height: 1.5.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 2.h,
                        width: 25.w,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _coffeesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No coffees available'));
        } else {
          final allCoffees = snapshot.data!;
          final filteredCoffees = _filterCoffees(allCoffees);
          final displayedCoffees = _getDisplayedCoffees(filteredCoffees);

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _coffeesFuture = ApiService.fetchCoffees();
              });
            },
            child: widget.isGridView
                ? GridView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.all(2.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 2.w,
                      mainAxisSpacing: 2.w,
                    ),
                    itemCount: displayedCoffees.length,
                    itemBuilder: (context, index) {
                      final coffee = displayedCoffees[index];
                      return CoffeeCardWidget(
                        coffee: coffee,
                        onTap: () => Navigator.pushNamed(
                            context, '/product-detail-screen'),
                        onLongPress: () => _showQuickActions(coffee),
                      );
                    },
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.all(2.w),
                    itemCount: displayedCoffees.length,
                    itemBuilder: (context, index) {
                      final coffee = displayedCoffees[index];
                      return Container(
                        height: 15.h,
                        margin: EdgeInsets.symmetric(
                            vertical: 1.h, horizontal: 2.w),
                        child: CoffeeCardWidget(
                          coffee: coffee,
                          onTap: () => Navigator.pushNamed(
                              context, '/product-detail-screen'),
                          onLongPress: () => _showQuickActions(coffee),
                        ),
                      );
                    },
                  ),
          );
        }
      },
    );
  }
}
