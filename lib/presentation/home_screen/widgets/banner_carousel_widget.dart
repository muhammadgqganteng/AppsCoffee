import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/api_service.dart';

class BannerCarouselWidget extends StatefulWidget {
  const BannerCarouselWidget({super.key});

  @override
  State<BannerCarouselWidget> createState() => _BannerCarouselWidgetState();
}

class _BannerCarouselWidgetState extends State<BannerCarouselWidget> {
  int _currentIndex = 0;

  late Future<List<Map<String, dynamic>>> _bannersFuture;

  @override
  void initState() {
    super.initState();
    _bannersFuture = _fetchBanners();
  }

  Future<List<Map<String, dynamic>>> _fetchBanners() async {
    // For demonstration, using static banners as API might not be available
    return [
      {
        "id": 1,
        "title": "Promo Spesial Hari Ini",
        "subtitle": "Diskon 30% untuk semua varian Latte",
        "image":
            "https://images.unsplash.com/photo-1509042239860-f550ce710b93?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
        "backgroundColor": Color(0xFF8B4513),
      },
      {
        "id": 2,
        "title": "Cappuccino Premium",
        "subtitle": "Nikmati kelezatan cappuccino terbaik",
        "image":
            "https://images.pexels.com/photos/312418/pexels-photo-312418.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
        "backgroundColor": Color(0xFF654321),
      },
      {
        "id": 3,
        "title": "Espresso Authentic",
        "subtitle": "Kopi murni dengan cita rasa otentik",
        "image":
            "https://images.pixabay.com/photo/2016/11/29/12/54/cafe-1869656_1280.jpg",
        "backgroundColor": Color(0xFFD2B48C),
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _bannersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            height: 20.h,
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return SizedBox(
            height: 20.h,
            child: Center(child: Text('Error loading banners')),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return SizedBox(
            height: 20.h,
            child: Center(child: Text('No banners available')),
          );
        } else {
          final banners = snapshot.data!;
          return Container(
            margin: EdgeInsets.symmetric(vertical: 2.h),
            child: Column(
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    height: 20.h,
                    viewportFraction: 0.9,
                    enlargeCenterPage: true,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 4),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    onPageChanged: (index, reason) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                  items: banners.map((banner) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: 90.w,
                          margin: EdgeInsets.symmetric(horizontal: 1.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                (banner["backgroundColor"] as Color)
                                    .withOpacity(0.8),
                                (banner["backgroundColor"] as Color),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: CustomImageWidget(
                                    imageUrl: banner["image"] as String,
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withOpacity(0.6),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 3.h,
                                  left: 4.w,
                                  right: 4.w,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        banner["title"] as String,
                                        style: AppTheme
                                            .lightTheme.textTheme.titleLarge
                                            ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 0.5.h),
                                      Text(
                                        banner["subtitle"] as String,
                                        style: AppTheme
                                            .lightTheme.textTheme.bodyMedium
                                            ?.copyWith(
                                          color: Colors.white.withOpacity(0.9),
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 2.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: banners.asMap().entries.map((entry) {
                    return Container(
                      width: _currentIndex == entry.key ? 8.w : 2.w,
                      height: 1.h,
                      margin: EdgeInsets.symmetric(horizontal: 1.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: _currentIndex == entry.key
                            ? AppTheme.lightTheme.primaryColor
                            : AppTheme.lightTheme.primaryColor.withOpacity(0.3),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
