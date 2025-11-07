
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shopping_app/core/api_service.dart';

class LoginRepository{

  final ApiService _apiService;
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  
  LoginRepository({required ApiService apiService}) : _apiService = apiService;

  Future<void> login({required String email, required String password}) async{
    try{
      final response = await _apiService.backendDio.post(
        '/login',
        data: {'email': email, 'password': password}
      );

      if(response.statusCode == 200 && response.data['token'] != null){
        final String token = response.data['token'];
        await _secureStorage.write(key: 'auth_token', value: token);
      }else{
        throw Exception('Login failed: invalid response from server');
      }
    }catch(e){
      print('Login error: $e');
      throw Exception('Failed to login. check credentials');
    }
}
  Future<void> register({
    required String email,
    required String password,
    required String name,
  })async{
    try{
      final response = await _apiService.backendDio.post(
        '/register',
        data: {'name': name, 'email': email, 'password': password}
      );

      if(response.statusCode == 200 && response.data['token'] != null){
        final String token = response.data['token'];
        await _secureStorage.write(key: 'auth_token', value: token);
      }else{
        throw Exception('Registration failed: invalid response from server');
      }
    }catch(e){
      print('Registration error: $e');
      throw Exception('Failed to register. the email may already be taken');
    }
  }

  Future<void> logout() async{
    _secureStorage.delete(key: 'auth_token');
  }

  Future<bool> hasToken()async{
    String? token = await _secureStorage.read(key: 'auth_token');
    return token != null;
  }
}