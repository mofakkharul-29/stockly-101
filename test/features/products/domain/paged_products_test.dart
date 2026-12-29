import 'package:flutter_test/flutter_test.dart';
import 'package:stockly_101/features/products/domain/paged_products.dart';
import 'package:stockly_101/features/products/domain/product.dart';

Product createDummyProduct() {
  return Product(
    id: 1,
    title: 'Test Product',
    description: 'A dummy product for testing',
    category: 'beauty',
    price: 10.0,
    discountPercentage: 5.0,
    rating: 4.5,
    stock: 20,
    sku: 'TEST-001',
    thumbnail: 'https://example.com/image.jpg',
    images: [],
    warrantyInformation: '1 year warranty',
    shippingInformation: 'Ships in 3 days',
    availabilityStatus: 'In Stock',
  );
}

void main() {
  test('returns true when more products are available', () {
    final products = List.generate(10, (_) => createDummyProduct());
    final page = PagedProducts(items: products, total: 194, skip: 0);
    expect(page.hasMore, isTrue);
  });
  test('hasMore returns false on the last page', () {
    final products = List.generate(4, (_) => createDummyProduct());

    final page = PagedProducts(items: products, total: 194, skip: 190);

    expect(page.hasMore, isFalse);
  });

  test('hasMore returns false at the boundary', () {
    final products = List.generate(10, (_) => createDummyProduct());

    final page = PagedProducts(items: products, total: 194, skip: 184);

    expect(page.hasMore, isFalse);
  });
}
