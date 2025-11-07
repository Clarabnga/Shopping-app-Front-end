import 'package:equatable/equatable.dart';
import 'package:bloc/bloc.dart';
import 'package:shopping_app/blocs/product/product_repository.dart';
import 'package:shopping_app/models/product_model.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _productRepository;

  ProductBloc({required ProductRepository productRepository}) 
  : _productRepository = productRepository,
  super(ProductInitial()){
    on<FetchProducts>(_onFetchProducts);
  }

  void _onFetchProducts(
    FetchProducts event,
    Emitter<ProductState> emit,
    )async{
      emit(ProductsLoading());
      try{
        final products = await _productRepository.getProducts();
        emit(ProductLoaded(products));
      }catch(e){
        emit(ProductError(e.toString()));
      }
    }
}

