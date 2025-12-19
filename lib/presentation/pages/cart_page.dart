import 'package:e_commerce/presentation/blocs/auth/auth_bloc.dart';
import 'package:e_commerce/presentation/blocs/cart/cart_bloc.dart';
import 'package:e_commerce/presentation/blocs/cart/cart_event.dart';
import 'package:e_commerce/presentation/blocs/cart/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;

    if (authState is! AuthAuthenticated) {
      Future.microtask(() => context.go('/login'));
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return const Center(child: Text('Your cart is empty'));
          }

          return ListView(
            children: state.items.entries.map((entry) {
              final product = entry.key;
              final qty = entry.value;

              return ListTile(
                leading: Image.network(product.imageUrl),
                title: Text(product.title),
                subtitle: Text('₹${product.price} x $qty'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    context.read<CartBloc>().add(RemoveItem(product));
                  },
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
