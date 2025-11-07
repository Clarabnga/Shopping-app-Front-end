
class Product {
  final int id;
  final String title;
  final String desc;
  final double price;
  final double rating;
  final String brand;
  final String image;


  const Product({
    required this.id,
    required this.title,
    required this.desc,
    required this.price,
    required this.image,
    required this.brand,
    required this.rating,
  });

  @override
  List<Object> get props => [id, title, desc, price, image, rating, brand];

  // factory Product.fromJson(Map<String, dynamic> json){
  //   return Product(
  //     id: json['id'], 
  //     title: json['title'], 
  //     desc: json['desc'], 
  //     price:( json['price']as num).toDouble(), 
  //     image: json['image']
  //   );
  // }
}