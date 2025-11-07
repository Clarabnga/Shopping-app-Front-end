part of 'cart_bloc.dart';

class CartState extends Equatable{
  final List<Product> cartItems;
  const CartState({this.cartItems = const []});

  double get totalPrice 
  => cartItems.fold(0, (total, current) => total + current.price);

  @override
  List<Object> get props => [cartItems];
}