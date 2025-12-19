import '../../domain/entities/product.dart';

class ProductMockData {
  static List<Product> products = List.generate(
    12,
    (index) => Product(
      id: 'P$index',
      title: 'Product $index',
      price: 499 + index * 50,
      imageUrl: 'https://via.placeholder.com/300',
      rating: 4.2,
      inStock: index % 2 == 0,
      description: 'This is a detailed description of Product $index',
    ),
  );
}
