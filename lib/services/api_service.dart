import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.sampleapis.com',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  static Future<List<Map<String, dynamic>>> fetchCoffees() async {
    try {
      final response = await _dio.get('/coffee/hot');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data
            .map((item) => {
                  'name': item['title'] ?? 'Unknown',
                  'image': item['image'] ?? '',
                  'rating': 4.5, // Default rating since API doesn't provide
                  'reviews': 100, // Default
                  'price': '\$5.00', // Default price
                  'category':
                      _mapCategory(item['title'] ?? ''), // Map to category
                  'isFavorite': false,
                })
            .toList();
      } else {
        throw Exception('Failed to load coffees');
      }
    } catch (e) {
      throw Exception('Error fetching coffees: $e');
    }
  }

  static String _mapCategory(String title) {
    String lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('cappuccino')) return 'cappuccino';
    if (lowerTitle.contains('espresso')) return 'espresso';
    if (lowerTitle.contains('latte')) return 'latte';
    if (lowerTitle.contains('americano')) return 'americano';
    return 'semua'; // Default
  }

  static Future<List<Map<String, dynamic>>> fetchCategories() async {
    // Since the API doesn't have categories, return hardcoded ones
    return [
      {
        "icon": "coffee",
        "color": 0xFF8B4513,
        "name": "Semua",
      },
      {
        "icon": "coffee",
        "color": 0xFF8B4513,
        "name": "Cappuccino",
      },
      {
        "icon": "coffee_maker",
        "color": 0xFF654321,
        "name": "Espresso",
      },
      {
        "icon": "local_cafe",
        "color": 0xFFD2B48C,
        "name": "Latte",
      },
      {
        "icon": "free_breakfast",
        "color": 0xFFBC9A6A,
        "name": "Americano",
      },
    ];
  }
}
