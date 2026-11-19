import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:merchant_inventory_vault/04-data/model/online_product.dart';

class OnlineProductSearchDataSource {
  static const String _host = 'world.openfoodfacts.org';
  static const String _path = '/cgi/search.pl';

  static const int _pageSize = 10;

  // Replace with your actual contact email.
  static const String _userAgent =
      'MerchantInventoryVault/1.0 (your-email@example.com)';

  final http.Client client;
  final bool _ownsClient;

  OnlineProductSearchDataSource({http.Client? client})
    : client = client ?? http.Client(),
      _ownsClient = client == null;

  Future<List<OnlineProduct>> searchProducts(String query) async {
    // 1. Validate the search query
    final searchTerm = query.trim();

    if (searchTerm.isEmpty) {
      return [];
    }

    // 2. Build the API URL
    final uri = Uri.https(_host, _path, {
      'search_terms': searchTerm,
      'search_simple': '1',
      'action': 'process',
      'json': '1',
      'page_size': _pageSize.toString(),
      'fields': 'product_name,brands,image_front_url,quantity,categories',
    });

    // 3. Send GET request
    late http.Response response;

    try {
      response = await client
          .get(uri, headers: {'User-Agent': _userAgent})
          .timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw Exception('Product search timed out. Check your connection.');
    } on http.ClientException catch (error) {
      throw Exception('Unable to connect to product server: $error');
    }

    // 4. Check HTTP response status
    if (response.statusCode != 200) {
      if (response.statusCode == 429) {
        throw Exception('Search limit reached. Please try again later.');
      }

      throw Exception('Product search failed. HTTP ${response.statusCode}');
    }

    // 5. Decode JSON response
    final decodedData = jsonDecode(response.body);

    if (decodedData is! Map<String, dynamic>) {
      throw const FormatException('Invalid API response format.');
    }

    // 6. Extract products list
    final productsJson = decodedData['products'];

    if (productsJson is! List) {
      throw const FormatException('Products list not found in response.');
    }

    // 7. Convert JSON products into OnlineProduct objects
    final List<OnlineProduct> products = [];

    for (final item in productsJson) {
      if (item is Map<String, dynamic>) {
        final product = OnlineProduct.fromJson(item);

        if (product.name.isNotEmpty) {
          products.add(product);
        }
      }
    }

    // 8. Return product data
    return products;
  }

  void dispose() {
    if (_ownsClient) {
      client.close();
    }
  }
}
