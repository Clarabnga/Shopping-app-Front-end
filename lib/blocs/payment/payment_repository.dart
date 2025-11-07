import 'package:shopping_app/models/payment_method_model.dart';

class PaymentRepository {
  Future<List<PaymentMethod>> getPaymentMethod() async{
    await Future.delayed(const Duration(milliseconds: 500));
    return const[
      PaymentMethod(code: 'bca_va', iconUrl: 'assets/images/bca_logo.jpg', name: 'BCA Virtual Account'),
      PaymentMethod(code: 'mandiri_va', iconUrl: 'assets/images/mandiri_logo.png', name: 'Mandiri Virtual Account'),
      PaymentMethod(code: 'gopay', iconUrl: 'assets/images/gopay_logo.png', name: 'GoPay/GoTo'),
      PaymentMethod(code: 'ovo', iconUrl: 'assets/images/ovo_logo.jpg', name: 'OVO')
    ];
  } 
}