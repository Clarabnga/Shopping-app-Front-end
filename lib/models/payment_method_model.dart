import 'package:equatable/equatable.dart';

class PaymentMethod extends Equatable{
  final String code;
  final String name;
  final String iconUrl;

  const PaymentMethod({
    required this.code,
    required this.iconUrl,
    required this.name,
  });

  @override
  List<Object> get props => [code, name, iconUrl];
}