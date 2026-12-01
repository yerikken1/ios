import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cart/cart_bloc.dart';
import '../cart/cart_event.dart';
import '../cart/cart_state.dart';
import '../theme.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your cart'),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return const Center(
              child: Text(
                'Nothing here yet.',
                style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    final product = state.items[index];

                    return Card(
                      child: ListTile(
                        title: Text(product.name),
                        subtitle: Text(
                          '${product.price.toStringAsFixed(0)} ₸',
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: journalRed,
                          ),
                          onPressed: () {
                            context.read<CartBloc>().add(
                                  RemoveProductEvent(product.id),
                                );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: journalBlack, width: 2)),
                ),
                child: Column(
                  children: [
                    Text(
                      'Total items: ${state.count}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Total: ${state.totalPrice.toStringAsFixed(0)} ₸',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          context.read<CartBloc>().add(
                                const ClearCartEvent(),
                              );
                        },
                        child: const Text('Clear All'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
