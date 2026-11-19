import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:merchant_inventory_vault/03_repository/onlinerepository/online_product_repository.dart';
import 'package:merchant_inventory_vault/04-data/data_source/online_product_search_data_source.dart';
import 'package:merchant_inventory_vault/04-data/model/online_product.dart';

// 1. Data Source Provider
final onlineProductDataSourceProvider = Provider<OnlineProductSearchDataSource>(
  (ref) {
    final dataSource = OnlineProductSearchDataSource();

    ref.onDispose(dataSource.dispose);

    return dataSource;
  },
);

// 2. Repository Provider
final onlineProductRepositoryProvider = Provider<OnlineProductRepository>((
  ref,
) {
  return OnlineProductRepository(
    dataSource: ref.watch(onlineProductDataSourceProvider),
  );
});

// 3. Search State
class OnlineProductSearchState {
  final List<OnlineProduct> products;
  final bool isLoading;
  final String? error;

  const OnlineProductSearchState({
    this.products = const [],
    this.isLoading = false,
    this.error,
  });
}

// 4. ViewModel
class OnlineProductSearchViewModel extends Notifier<OnlineProductSearchState> {
  @override
  OnlineProductSearchState build() {
    return const OnlineProductSearchState();
  }

  Future<void> searchProducts(String query) async {
    if (query.trim().isEmpty) {
      clearSearch();
      return;
    }

    state = const OnlineProductSearchState(isLoading: true);

    try {
      final products = await ref
          .read(onlineProductRepositoryProvider)
          .searchProducts(query);

      state = OnlineProductSearchState(
        products: List.unmodifiable(products),
        isLoading: false,
      );
    } catch (error) {
      final message = error.toString();

      state = OnlineProductSearchState(
        isLoading: false,
        error: message.startsWith('Exception: ')
            ? message.substring(11)
            : message,
      );
    }
  }

  void clearSearch() {
    state = const OnlineProductSearchState();
  }
}

// 5. Notifier Provider
final onlineProductSearchViewModelProvider =
    NotifierProvider<OnlineProductSearchViewModel, OnlineProductSearchState>(
      OnlineProductSearchViewModel.new,
    );
