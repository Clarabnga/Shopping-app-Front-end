import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/blocs/auth/login_bloc.dart';
import 'package:shopping_app/blocs/auth/login_repository.dart';
import 'package:shopping_app/blocs/cart/cart_bloc.dart';
import 'package:shopping_app/blocs/product/product_repository.dart';
import 'package:shopping_app/blocs/shipping/shipping_repository.dart';
import 'package:shopping_app/pages/login_page.dart';
import 'core/api_service.dart';
import 'package:provider/provider.dart';
import 'core/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(
    create: (_) => ThemeProvider(),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, themeProvider, child) {
      return MultiRepositoryProvider(
        providers: [
          RepositoryProvider(
            create: (context) => LoginRepository(apiService: ApiService()),
          ),
          RepositoryProvider(
            create: (context) => ProductRepository(apiService: ApiService()),
          ),
          RepositoryProvider(
            create: (context) => ShippingRepository()),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => LoginBloc(
                loginRepository: context.read<LoginRepository>(),
              ),
            ),
            BlocProvider(
              create: (context) => CartBloc(),
            ),
          ],
          child: MaterialApp(
            title: 'Ecommerce App',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.themeMode,
            theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                useMaterial3: true
                ),
                darkTheme: ThemeData(
                  brightness: Brightness.dark,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: Colors.deepPurple,
                    brightness: Brightness.dark
                    ),
                    useMaterial3: true, 
                  ),
            home: const LoginPage(),
          ),
        ),
      );
    });
  }
}
