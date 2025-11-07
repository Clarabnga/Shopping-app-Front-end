import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/blocs/shipping/shipping_bloc.dart';
import 'package:shopping_app/blocs/shipping/shipping_repository.dart';
import 'package:shopping_app/models/shipping_model.dart';
import 'package:shopping_app/pages/payment_page.dart';

class ShippingPage extends StatefulWidget {
  const ShippingPage({super.key});

  @override
  State<ShippingPage> createState() => _ShippingPageState();
}

class _ShippingPageState extends State<ShippingPage> {
  ShippingService? _selectedService;

  @override
  Widget build(BuildContext context){
    return BlocProvider(
      create: (context) => ShippingBloc(
        shippingRepository: context.read<ShippingRepository>()
      )..add(FetchShippingCost()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Select Your Shipping')),
        body: BlocBuilder<ShippingBloc, ShippingState>(
          builder: (context, state) {
            if(state is ShippingLoading){
              return Center(child: CircularProgressIndicator());
            }
            if(state is ShippingLoaded){
              return ListView.builder(
                itemCount: state.shippingCosts.length,
                itemBuilder: (context, index){
                  final courier = state.shippingCosts[index];
                  return Card(
                    margin:  const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                            child: Text(courier.name, style: Theme.of(context).textTheme.titleLarge),
                          ),
                          ...courier.costs.map((service) {
                            return  RadioListTile<ShippingService>(
                              title: Text(service.service),
                              subtitle: Text('${service.description}\nCosts: \$${service.cost.toStringAsFixed(2)} (est. ${service.etd})'),
                              value: service, 
                              groupValue: _selectedService, 
                              onChanged: (value){
                                  setState(() {
                                    _selectedService = value;
                                  });
                                  print('Selected: ${value?.description}');
                              }
                              );
                          }).toList(),
                      ],
                    ),
                  );
                }
                );
            }
            if(state is ShippingError){
              return Center(child: Text(state.message));
            }
            return const Center(child: Text('Select an Address to see Shipping opitons'));
          },
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: _selectedService == null ? null : (){
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => PaymentPage(selectedShipping: _selectedService!),
                )
              );
            },
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            child:Text('Continue Payment')
             ),
          )
        ),
    );
  }
}