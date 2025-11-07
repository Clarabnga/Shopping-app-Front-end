import 'package:equatable/equatable.dart';

class ShippingCost extends Equatable{
  final String code;
  final String name;
  final List<ShippingService> costs;

  const ShippingCost({required this.code, required this.name, required this.costs});

  @override
  List<Object> get props => [code, name, costs];
}

class ShippingService extends Equatable{
  final String service;
  final String description;
  final double cost;
  final String etd; //estimation

  const ShippingService({required this.service, required this.description, required this.cost, required this.etd});

  @override
  List<Object> get props => [service, description, cost, etd];
}