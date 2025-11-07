
import 'package:equatable/equatable.dart';
import 'package:shopping_app/blocs/shipping/shipping_repository.dart';
import 'package:shopping_app/models/shipping_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'shipping_event.dart';
part 'shipping_state.dart';


class ShippingBloc extends Bloc<ShippingEvent, ShippingState> {
  final ShippingRepository _shippingRepository;

  ShippingBloc({required ShippingRepository shippingRepository})
  : _shippingRepository = shippingRepository,
   super(ShippingInitial()){
    on<FetchShippingCost>(_onFetchShippingCost);
   }

  void _onFetchShippingCost (
    FetchShippingCost event,
    Emitter<ShippingState> emit,
  )async{
    emit(ShippingLoading());
    try{
      final costs = await _shippingRepository.getShippingCost();
      emit(ShippingLoaded(costs));
    }catch(e){
      emit(ShippingError(e.toString()));
    }
  }
}