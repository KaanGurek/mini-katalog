import 'package:flutter/material.dart';

import '../models/product.dart';

class CartPage extends StatefulWidget {
  final List<Product> cart;

  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<Product> get uniqueProducts {
    final names = <String>{};
    return widget.cart.where((product) {
      if (names.contains(product.name)) return false;
      names.add(product.name);
      return true;
    }).toList();
  }

  int quantity(Product product) {
    return widget.cart.where((item) => item.name == product.name).length;
  }

  double get total {
    return widget.cart.fold(0, (sum, product) => sum + product.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
        actions: [
          if (widget.cart.isNotEmpty)
            IconButton(
              tooltip: 'Sepeti temizle',
              onPressed: () => setState(widget.cart.clear),
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      body: widget.cart.isEmpty
          ? const Center(child: Text('Sepetiniz boş'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: uniqueProducts.length,
                    itemBuilder: (context, index) {
                      final product = uniqueProducts[index];
                      final count = quantity(product);
                      return Card(
                        child: ListTile(
                          leading: SizedBox(
                            width: 56,
                            height: 56,
                            child: Image.asset(
                              product.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  const Icon(Icons.image_not_supported),
                            ),
                          ),
                          title: Text(product.name),
                          subtitle: Text(
                            '${product.price.toStringAsFixed(2)} TL  |  Ara Toplam: ${(product.price * count).toStringAsFixed(2)} TL',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Adedi azalt',
                                onPressed: () {
                                  final itemIndex = widget.cart.indexOf(
                                    product,
                                  );
                                  setState(
                                    () => widget.cart.removeAt(itemIndex),
                                  );
                                },
                                icon: const Icon(Icons.remove),
                              ),
                              Text('$count'),
                              IconButton(
                                tooltip: 'Adedi artır',
                                onPressed: count < product.stock
                                    ? () => setState(
                                        () => widget.cart.add(product),
                                      )
                                    : null,
                                icon: const Icon(Icons.add),
                              ),
                              IconButton(
                                tooltip: 'Ürünü kaldır',
                                onPressed: () {
                                  setState(() {
                                    widget.cart.removeWhere(
                                      (item) => item.name == product.name,
                                    );
                                  });
                                },
                                icon: const Icon(Icons.delete_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Toplam', style: TextStyle(fontSize: 18)),
                        Text(
                          '${total.toStringAsFixed(2)} TL',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
