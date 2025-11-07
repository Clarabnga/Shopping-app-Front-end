
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/models/product_model.dart';
part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddToCart>(_onAddToCart);;
    on<RemoveFromCart>(_onRemoveFromCart);
  }

  void _onAddToCart (AddToCart event, Emitter<CartState> emit){
    final List<Product> updatedItems = List.from(state.cartItems)
    ..add(event.product);
    emit(CartState(cartItems: updatedItems));
    print('product added: ${event.product.title} total items: ${updatedItems.length}');
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit){
    final List<Product> updatedItems = List.from(state.cartItems)
    ..remove(event.product);
    emit(CartState(cartItems: updatedItems));
    print('Product remove: ${event.product.title}. Total items: ${updatedItems.length}');
  }
}