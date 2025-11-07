import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/blocs/product/product_repository.dart'; 
import 'package:shopping_app/blocs/search/search_bloc.dart'; 
import 'package:shopping_app/pages/detail_product_page.dart';


class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(BuildContext context, String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchBloc>().add(SearchQueryChanged(query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(
        productRepository: RepositoryProvider.of<ProductRepository>(context),
      ),
      child: Builder(
        builder: (context) { 
          return Scaffold(
            appBar: AppBar(
              title: const Text('Search Products'),
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    autofocus: true,
                    decoration: const InputDecoration(
                      labelText: 'Search',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                   
                    onChanged: (value) => _onSearchChanged(context, value),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<SearchBloc, SearchState>(
                    builder: (context, state) {
                      if (state is SearchInitial) {
                        return const Center(child: Text('Start typing to search...'));
                      }
                      if (state is SearchLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state is SearchLoaded) {
                        if (state.products.isEmpty) {
                          return const Center(child: Text('No products found.'));
                        }
                        return ListView.builder(
                          itemCount: state.products.length,
                          itemBuilder: (context, index) {
                            final product = state.products[index];
                            return ListTile(
                              leading: Image.network(product.image,
                                  width: 50, height: 50, fit: BoxFit.cover),
                              title: Text(product.title),
                              subtitle:
                                  Text('\$${product.price.toStringAsFixed(2)}'),
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            ProductDetail(product: product)));
                              },
                            );
                          },
                        );
                      }
                      if (state is SearchError) {
                        return Center(child: Text(state.message));
                      }
                      return Container();
                    },
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}