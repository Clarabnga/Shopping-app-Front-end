
import 'package:dio/dio.dart';



class ApiService {
  final Dio _dio;
  final Dio _backendDio;

  static const String _baseUrl = 'https://dummyjson.com/';
  static const String _loginBaseUrl = 'http://10.0.2.2:8000/api';

  ApiService()
  : _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    )),

    _backendDio = Dio(BaseOptions(
      baseUrl: _loginBaseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      },
    )){

    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    _backendDio.interceptors.add(LogInterceptor(request: true, responseBody: true));
    }
  Dio get dio => _dio;
  Dio get backendDio => _backendDio;
}