import 'package:flutter/material.dart';
import 'views/discover/discover_view.dart';
import 'views/detail/product_detail_view.dart';
import 'views/cart/cart_view.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatelessWidget {
  const MiniCatalogApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Takı Atölyesi Kataloğu',
      initialRoute: '/',
      routes: {
        '/': (context) => const DiscoverView(),
        '/detail': (context) => const ProductDetailView(),
        '/cart': (context) => const CartView(),
      },
    );
  }
}