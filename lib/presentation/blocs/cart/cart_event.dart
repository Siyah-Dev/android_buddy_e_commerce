import 'package:equatable/equatable.dart';
import '../../../domain/entities/product.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

/// Add item to cart
class AddItem extends CartEvent {
  final Product product;
  final int quantity;

  const AddItem(this.product, this.quantity);

  @override
  List<Object?> get props => [product, quantity];
}

/// Remove item from cart
class RemoveItem extends CartEvent {
  final Product product;

  const RemoveItem(this.product);

  @override
  List<Object?> get props => [product];
}

/// Update quantity (for future use)
class UpdateQuantity extends CartEvent {
  final Product product;
  final int quantity;

  const UpdateQuantity(this.product, this.quantity);

  @override
  List<Object?> get props => [product, quantity];
}

/// Clear entire cart
class ClearCart extends CartEvent {
  const ClearCart();
}
