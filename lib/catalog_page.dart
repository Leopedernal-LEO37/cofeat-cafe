import 'package:flutter/material.dart';
import 'models/product.dart';
import 'widgets/product_widgets.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.onProductTap,
    required this.isDark,
    required this.onThemeToggle,
  });

  final List<Product> items;
  final Function(Product) onProductTap;
  final bool isDark;
  final VoidCallback onThemeToggle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cofeat Café 𖠚'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: onThemeToggle,
            tooltip: 'Toggle light and dark mode',
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          // Below 600 pixels: List layout
          if (width < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];

                return ProductTile(
                  product: product,
                  onTap: () => onProductTap(product),
                );
              },
            );
          }

          // 600 to 839 pixels: 2-column grid
          // 840 pixels and above: 3-column grid
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: width < 840 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];

              return ProductCard(
                product: product,
                onTap: () => onProductTap(product),
              );
            },
          );
        },
      ),
    );
  }
}