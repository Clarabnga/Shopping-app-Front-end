import 'package:equatable/equatable.dart';
// import 'package:json_annotation/json_annotation.dart';


class Address extends Equatable{
  final String city;
  final String postalCode;
  final String street;
  final String country;

  const Address({
    required this.street,
    required this.postalCode,
    required this. country,
    required this.city,
  });

  Map<String, dynamic> toJson(){
    return{
      'street': street,
      'country': country,
      'postalCode': postalCode,
      'city':  city,

    };
  }

  factory Address.fromJson(Map<String, dynamic> json){
    return Address(
      street: json['street'], 
      postalCode: json['postalCode'], 
      country: json['country'], 
      city: json['city']
      );
  }

  @override
  List<Object> get props => [street, city, postalCode, country];

}