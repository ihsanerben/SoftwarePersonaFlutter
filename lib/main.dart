import 'package:flutter/material.dart';

import 'data/products_repository.dart';
import 'models/product.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatefulWidget {
  const MiniCatalogApp({super.key});

  @override
  State<MiniCatalogApp> createState() => _MiniCatalogAppState();
}

class _MiniCatalogAppState extends State<MiniCatalogApp> {
  final ProductsRepository _repository = ProductsRepository();
  final Set<int> _favoriteIds = <int>{};

  void _toggleFavorite(int productId) {
    setState(() {
      if (_favoriteIds.contains(productId)) {
        _favoriteIds.remove(productId);
      } else {
        _favoriteIds.add(productId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog Uygulamasi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: HomeScreen(
        repository: _repository,
        favoriteIds: _favoriteIds,
        onToggleFavorite: _toggleFavorite,
      ),
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final product = settings.arguments as Product;
          return MaterialPageRoute<void>(
            builder: (_) => ProductDetailScreen(
              product: product,
              isFavorite: _favoriteIds.contains(product.id),
              onToggleFavorite: () => _toggleFavorite(product.id),
            ),
          );
        }
        return null;
      },
    );
  }
}
