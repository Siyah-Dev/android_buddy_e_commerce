import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String title;
  final double price;
  final String imageUrl;
  final double rating;
  final bool inStock;
  final String description;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.inStock,
    required this.description,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    price,
    imageUrl,
    rating,
    inStock,
    description,
  ];
}
