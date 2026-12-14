import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  test('Product.fromJson and toJson round-trip', () {
    final json = {
      'name': 'Kablosuz Mouse',
      'price': 349.90,
      'stock': 25,
      'image': 'assets/images/mouse.jpg',
      'description': 'Kablosuz mouse',
    };

    final product = Product.fromJson(json);

    expect(product.toJson(), json);
  });
}
