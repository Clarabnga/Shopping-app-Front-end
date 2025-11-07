  import 'package:shared_preferences/shared_preferences.dart';
  import 'package:shopping_app/models/address_model.dart';
  import 'dart:convert';

  class AddressService{
    static const _key = 'user_addresses';

    Future<void> SaveAddress(List<Address> addresses) async{
      final prefs = await SharedPreferences.getInstance();
      final String encodedData = jsonEncode(addresses.map((e) => e.toJson()).toList());
      await prefs.setString(_key, encodedData);
    }

    Future <List<Address>> loadAddresses() async{
      final prefs = await SharedPreferences.getInstance();
      final String? encodedData = prefs.getString(_key);

      if(encodedData != null){
        final List<dynamic> decodedData = jsonDecode(encodedData);
        return decodedData.map((e) => Address.fromJson(e)).toList();
      }
    return [];
    }
  }