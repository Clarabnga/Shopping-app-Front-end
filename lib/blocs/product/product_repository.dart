import 'package:shopping_app/core/api_service.dart';
import 'package:shopping_app/models/product_model.dart';


class ProductRepository{
  final ApiService _apiService;  

  ProductRepository({required ApiService apiService}) : _apiService = apiService;

  Future<List<Product>> getProducts() async{
    try{
      final response = await _apiService.dio.get('products');
      final List<dynamic> productList = response.data['products'];

      return productList.map((json) {
        return Product(
          id: json['id'], 
          title: json['title'], 
          desc: json['description'], 
          price: (json['price'] as num).toDouble(), 
          image: json['thumbnail'], 
          brand: json['brand'] ?? 'No brand', 
          rating: (json['rating'] as num).toDouble()
          );
      }).toList();

    }catch(e){
      print('error fetching products: $e');
      throw Exception('failed to load products');
    }
  }

  Future<List<Product>> searchProducts(String query)async{
    try{
      final response = await _apiService.dio.get('products/search', queryParameters: {'q': query});
      final List<dynamic> productList = response.data['products'];

      return productList.map((json) {
        return Product(
          id: json['id'], 
          title: json['title'], 
          desc: json['description'], 
          price: (json['price'] as num).toDouble(), 
          image: json['thumbnail'], 
          brand: json['brand'] ?? 'No brand', 
          rating: (json['rating'] as num).toDouble()
          );
      }).toList();
    }catch(e){
      print('error searching products: $e');
      throw Exception('Failed to search product');
    }
  }
}