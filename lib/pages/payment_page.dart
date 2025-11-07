import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/blocs/cart/cart_bloc.dart';
import 'package:shopping_app/blocs/payment/payment_repository.dart';
import 'package:shopping_app/models/payment_method_model.dart';
import 'package:shopping_app/models/shipping_model.dart';

class PaymentPage extends StatefulWidget {
  final ShippingService selectedShipping;
  const PaymentPage({super.key, required this.selectedShipping});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  PaymentMethod? _selectedPaymentMethod;
  List<PaymentMethod> _paymentMethods = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    PaymentRepository().getPaymentMethod().then((methods) {
      setState(() {
        _paymentMethods = methods;
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final cartState = context.read<CartBloc>().state;
    final itemsTotal = cartState.totalPrice;
    final shippingTotal = widget.selectedShipping.cost;
    final grandTotal = itemsTotal + shippingTotal;

    return Scaffold(
      appBar: AppBar(title: const Text('Payment Method')),
      body: _isLoading 
      ? const Center(child: CircularProgressIndicator())
      : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order Summary', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    _buildCostRow('Items Total:', itemsTotal),
                    const SizedBox(height: 8),
                    _buildCostRow('Shipping Total:', shippingTotal),
                    const Divider(),
                    _buildCostRow('Grand Total:', grandTotal),
                  ],
                ),
                 ),
            ),
            const SizedBox(height: 24,),
            Text('Select Payment Method', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _paymentMethods.length,
              itemBuilder: (context, index) {
                final paymentMethod = _paymentMethods[index];
                return RadioListTile<PaymentMethod>(
                  title: Text(paymentMethod.name),
                  secondary: Image.asset(paymentMethod.iconUrl, width: 40),
                  value: paymentMethod, 
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value){
                    setState(() {
                      _selectedPaymentMethod = value;
                    });
                  }
                  );
              },
            ),

          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
          onPressed: _selectedPaymentMethod == null? null : (){
            //TODO: NAVIGATE TO PAYMENT GATEAWAY
            print('placing order with: ${_selectedPaymentMethod!.name}');
          }, 
          child: const Text('Place Order')
          ),
        ),
    );
  }
  Widget _buildCostRow(String title, num value, {bool isBold = false}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontWeight: isBold? FontWeight.bold : FontWeight.normal)),
        Text('\$${value.toStringAsFixed(2)}', style: TextStyle(fontWeight: isBold? FontWeight.bold : FontWeight.normal))
      ],
    );
  }
}