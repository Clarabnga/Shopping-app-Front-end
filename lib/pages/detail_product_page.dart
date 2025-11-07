import 'package:flutter/material.dart';
import 'package:shopping_app/blocs/cart/cart_bloc.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetail extends StatefulWidget {
  final Product product;

  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  final List<bool> _isExpanded = [true];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.product.image,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                )),
            const SizedBox(height: 24),
            Text(
              widget.product.title,
              style: textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 20,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.product.rating.toString(),
                    style: textTheme.titleMedium,
                  )
                ]),
                Text(
                  '\$${widget.product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ExpansionPanelList(
              elevation: 1,
              expandedHeaderPadding: const EdgeInsets.all(0),
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  _isExpanded[index] = !isExpanded;
                });
              },
              children: [
                ExpansionPanel(
                  headerBuilder: (_, __) => const ListTile(title: Text('Description')),
                  body: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(widget.product.desc),
                ),
                isExpanded: _isExpanded[0]
                )
              ],
            ),
            const SizedBox(height: 32),
            ElevatedButton(
                onPressed: () {
                  context.read<CartBloc>().add(AddToCart(widget.product));
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    duration: Duration(seconds: 2) ,
                    content: Text('Added to cart!'),
                    backgroundColor: Colors.green,
                  ));
                },
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50)),
                child: const Text('Add to Cart'))
          ],
        ),
      ),
    );
  }
}
