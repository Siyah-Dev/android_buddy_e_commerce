part of 'product_bloc.dart';

/// Base class for all product states
abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

/// Initial / loading state
class ProductLoading extends ProductState {
  const ProductLoading();
}

/// Loaded successfully
class ProductLoaded extends ProductState {
  final List<Product> products;

  const ProductLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

/// Error state (future-proof)
class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
