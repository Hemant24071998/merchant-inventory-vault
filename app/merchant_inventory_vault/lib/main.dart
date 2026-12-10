import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

// Central navigation routes
import 'package:merchant_inventory_vault/app_routes/app_routes.dart';

// Presentation screens
import 'package:merchant_inventory_vault/01_Presentation/dashboard/dashboard.dart';
import 'package:merchant_inventory_vault/01_Presentation/product%20list/product_list.dart';
import 'package:merchant_inventory_vault/01_Presentation/category/categories.dart';
import 'package:merchant_inventory_vault/01_Presentation/more/more_page.dart';

// Hive models and category catalogue
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/04-data/model/category_catalogue.dart';

// Seed predefined categories into Hive.
Future<void> seedDefaultCategories() async {
  final categoryBox = Hive.box<Category>('category');

  for (final option in categoryOptions) {
    final exists = categoryBox.values.any(
      (category) =>
          category.name.trim().toLowerCase() ==
          option.name.trim().toLowerCase(),
    );

    if (!exists) {
      final category = Category(
        id: const Uuid().v4(),
        name: option.name,
        description: null,
        iconName: option.iconPath,
      );

      await categoryBox.put(category.id, category);
    }
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive.
  await Hive.initFlutter();

  // Register Hive adapters.
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(ProductAdapter());
  }

  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(CategoryAdapter());
  }

  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(UnitAdapter());
  }

  // Open database boxes.
  await Hive.openBox<Product>('product');
  await Hive.openBox<Category>('category');

  // Insert predefined categories if missing.
  await seedDefaultCategories();

  // Start application with shared Riverpod state.
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          // Register all main application routes.
          initialRoute: AppRoutes.dashboard,

          routes: {
            AppRoutes.dashboard: (_) => const Dashbord(),
            AppRoutes.products: (_) => const ProductList(),
            AppRoutes.categories: (_) => const Categories(),
            AppRoutes.more: (_) => const MorePage(),
          },
        );
      },
    );
  }
}
