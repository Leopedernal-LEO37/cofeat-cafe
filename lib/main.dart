import 'package:flutter/material.dart';
import 'data/sample_products.dart';
import 'models/product.dart';
import 'catalog_page.dart';
import 'product_detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  ThemeMode _themeMode = ThemeMode.light;
  
  // Switch between light and dark themes.
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  // Open the selected coffee's detail page.
  void _openProduct(Product product) {
  _navigatorKey.currentState!.push(
    MaterialPageRoute(
      builder: (context) => ProductDetailPage(product: product),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Cofeat Café 𖠚',
      themeMode: _themeMode,

      // Light theme
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      // Dark theme
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      home: CatalogPage(
        items: sampleProducts,
        onProductTap: _openProduct,
        isDark: _themeMode == ThemeMode.dark,
        onThemeToggle: _toggleTheme,
      ),
    );
  }
}