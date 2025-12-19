import 'package:equatable/equatable.dart';
import '../../../domain/entities/product.dart';

class CartState extends Equatable {
  final Map<Product, int> items;

  const CartState(this.items);

  double get subtotal {
    double total = 0;
    for (final entry in items.entries) {
      total += entry.key.price * entry.value;
    }
    return total;
  }

  double get tax => subtotal * 0.05; // 5% mock tax

  double get total => subtotal + tax;

  bool get isEmpty => items.isEmpty;

  @override
  List<Object?> get props => [items];
}
