
part of 'product_bloc.dart';

abstract class ProductState{
  const ProductState();
  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState{}

class ProductsLoading extends ProductState{}

class ProductLoaded extends ProductState{
  final List<Product> products;
  const ProductLoaded(this.products);
  @override
  List<Object> get props => [products];
}

class ProductError extends ProductState{
  final String error;
  const ProductError(this.error);
  @override
  List<Object> get props => [error];
}