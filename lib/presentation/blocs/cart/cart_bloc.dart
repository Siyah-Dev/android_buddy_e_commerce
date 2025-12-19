import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../domain/entities/product.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState({})) {
    on<AddItem>(_onAddItem);
    on<RemoveItem>(_onRemoveItem);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  void _onAddItem(AddItem event, Emitter<CartState> emit) {
    final updatedItems = Map<Product, int>.from(state.items);

    updatedItems[event.product] =
        (updatedItems[event.product] ?? 0) + event.quantity;

    emit(CartState(updatedItems));
  }

  void _onRemoveItem(RemoveItem event, Emitter<CartState> emit) {
    final updatedItems = Map<Product, int>.from(state.items);
    updatedItems.remove(event.product);
    emit(CartState(updatedItems));
  }

  void _onUpdateQuantity(UpdateQuantity event, Emitter<CartState> emit) {
    final updatedItems = Map<Product, int>.from(state.items);

    if (event.quantity <= 0) {
      updatedItems.remove(event.product);
    } else {
      updatedItems[event.product] = event.quantity;
    }

    emit(CartState(updatedItems));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    emit(const CartState({}));
  }
}
