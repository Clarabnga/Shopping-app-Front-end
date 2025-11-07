
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/blocs/cart/cart_bloc.dart';
import 'package:shopping_app/pages/address_book_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.cartItems.isEmpty) {
            return const Center(
              child: Text('Your Cart is empty :('),
            );
          }
          return Column(children: [
            Expanded(
                child: ListView.builder(
                    itemCount: state.cartItems.length,
                    itemBuilder: (context, index) {
                      final product = state.cartItems[index];
                      return ListTile(
                          leading: Image.network(
                            product.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(product.title),
                          subtitle:
                              Text('\$${product.price.toStringAsFixed(2)}'),
                          trailing: IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () {
                                context
                                    .read<CartBloc>()
                                    .add(RemoveFromCart(product));
                              }));
                    })),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total:',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '\$${state.totalPrice.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold
                            ),
                          )
                        ],
                      ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: ElevatedButton(
                          onPressed: (){
                            showDialog(
                              context: context, 
                              builder: (BuildContext dialogContext){
                                return AlertDialog(
                                  title: const Text('Confirm checkout'),
                                  content: Text('Are u sure want to proceed with ${state.cartItems.length} items?'),
                                  actions: <Widget>[
                                    TextButton(
                                      onPressed: (){
                                        Navigator.of(dialogContext).pop();
                                      }, child: const Text('Cancel')),
                                      TextButton(
                                        onPressed: (){
                                         Navigator.of(dialogContext).pop();
                                         Navigator.of(context).push(MaterialPageRoute(builder: (context) => const AddressBookPage()));

                                        }, child: const Text('Confirm'))
                                  ],
                                );
                              });
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50)
                          ),
                           child: const Text('Proceed to Checkout')),
                        )
          ]);
        },
      ),
    );
  }
}
