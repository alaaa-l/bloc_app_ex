import 'package:bloc_app_test/features/home/bloc/home_bloc.dart';
import 'package:bloc_app_test/features/cart/bloc/cart_bloc.dart';
import 'package:bloc_app_test/features/wishlist/bloc/wishlist_bloc.dart';
import 'package:bloc_app_test/features/home/ui/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(create: (context) => HomeBloc()),
        BlocProvider<CartBloc>(create: (context) => CartBloc()),
        BlocProvider<WishlistBloc>(create: (context) => WishlistBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}
