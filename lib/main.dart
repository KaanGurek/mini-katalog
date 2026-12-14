import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'models/product.dart';
import 'pages/cart_page.dart';
import 'pages/product_detail_page.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        useMaterial3: true,
      ),
      home: const CatalogPage(),
      onGenerateRoute: (settings) {
        if (settings.name == '/product-detail') {
          return MaterialPageRoute<void>(
            builder: (_) =>
                ProductDetailPage(product: settings.arguments as Product),
          );
        }
        return null;
      },
    );
  }
}

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  List<Product> products = [];
  final List<Product> cart = [];
  String query = '';
  String sort = 'default';
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/products.json',
      );
      final List<dynamic> data = jsonDecode(jsonString) as List<dynamic>;
      if (!mounted) return;
      setState(() {
        products = data
            .map((item) => Product.fromJson(item as Map<String, dynamic>))
            .toList();
        isLoading = false;
      });
    } catch (exception) {
      if (!mounted) return;
      setState(() {
        error = 'Urunler yuklenemedi: $exception';
        isLoading = false;
      });
    }
  }

  int remainingStock(Product product) {
    final inCart = cart.where((item) => item.name == product.name).length;
    return product.stock - inCart;
  }

  void addToCart(Product product) {
    if (remainingStock(product) <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Stokta yeterli urun yok')));
      return;
    }
    setState(() => cart.add(product));
  }

  List<Product> get filteredProducts {
    final result = products.where((product) {
      return product.name.toLowerCase().contains(query.trim().toLowerCase());
    }).toList();

    if (sort == 'priceAsc') {
      result.sort((a, b) => a.price.compareTo(b.price));
    } else if (sort == 'priceDesc') {
      result.sort((a, b) => b.price.compareTo(a.price));
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Katalog'),
        actions: [
          IconButton(
            tooltip: 'Sepet',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => CartPage(cart: cart)),
              );
              if (mounted) setState(() {});
            },
            icon: Badge(
              isLabelVisible: cart.isNotEmpty,
              label: Text('${cart.length}'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => query = value),
              decoration: const InputDecoration(
                hintText: 'Urun ara...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.sort),
                const SizedBox(width: 8),
                const Text('Sirala'),
                const Spacer(),
                DropdownButton<String>(
                  value: sort,
                  items: const [
                    DropdownMenuItem(
                      value: 'default',
                      child: Text('Varsayilan'),
                    ),
                    DropdownMenuItem(
                      value: 'priceAsc',
                      child: Text('Fiyat: Artan'),
                    ),
                    DropdownMenuItem(
                      value: 'priceDesc',
                      child: Text('Fiyat: Azalan'),
                    ),
                  ],
                  onChanged: (value) =>
                      setState(() => sort = value ?? 'default'),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : error != null
                ? Center(child: Text(error!))
                : filteredProducts.isEmpty
                ? const Center(child: Text('Urun bulunamadi'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => Navigator.pushNamed(
                            context,
                            '/product-detail',
                            arguments: product,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Image.asset(
                                  product.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => const Icon(
                                    Icons.image_not_supported,
                                    size: 48,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${product.price.toStringAsFixed(2)} TL',
                                    ),
                                    Text('Stok: ${remainingStock(product)}'),
                                    const SizedBox(height: 8),
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton(
                                        onPressed: remainingStock(product) > 0
                                            ? () => addToCart(product)
                                            : null,
                                        child: const Text('Sepete Ekle'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
