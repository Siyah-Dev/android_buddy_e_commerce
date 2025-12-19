part of 'product_bloc.dart';

/// Base class for all product events
abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

/// Triggered when products need to be loaded
class LoadProducts extends ProductEvent {
  const LoadProducts();
}

/// (Optional Bonus) Pull-to-refresh simulation
class RefreshProducts extends ProductEvent {
  const RefreshProducts();
}
