import 'dart:convert';
import 'package:shopping_app/core/shipping_service.dart';
import 'package:shopping_app/models/shipping_model.dart';

class ShippingRepository {
  Future <List<ShippingCost>> getShippingCost() async {
    try{
      await Future.delayed(const Duration(seconds: 2));
      final List<dynamic> responseData = jsonDecode(shippingData);

      return responseData.map((json) {
        final List<dynamic> costList = json['costs'];
        final List<ShippingService> services = costList.map((costJson) {
          return ShippingService(
            service: costJson['service'], 
            description: costJson['description'], 
            cost: (costJson['cost'] as num).toDouble(), 
            etd: costJson['etd']
            );
        }).toList();
        return ShippingCost(
          code: json['code'], 
          name: json['name'], 
          costs: services
          );
      }).toList();
  }catch(e){
    throw Exception('Failed to Load Shipping cost');
  }
  }
}