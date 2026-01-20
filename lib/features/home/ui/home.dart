import 'package:bloc_app_test/features/cart/bloc/cart_bloc.dart';
import 'package:bloc_app_test/features/cart/ui/cart.dart';
import 'package:bloc_app_test/features/home/bloc/home_bloc.dart';
import 'package:bloc_app_test/features/home/ui/product_tile_widget.dart';
import 'package:bloc_app_test/features/wishlist/ui/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(HomeInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
      listener: (context, state) {
        if (state is HomeNavigateToWishlistPageActionState) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => Wishlist()));
        } else if (state is HomeNavigateToCartPageActionState) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => Cart()));
        } else if (state is HomeProductItemAddedToCartActionState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Item added to cart")));
        } else if (state is HoomeProductItemWishlistedActionState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Item added to wishlist")));
        }
      },

      builder: (context, state) {
        if (state is HomeLoadingState) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        } else if (state is HomeLoadedSuccessState) {
          final successState = state as HomeLoadedSuccessState;
          print("HOME LOADED SUCCESS");
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.teal,
              title: Text(
                'The Grocery Store',
                style: TextStyle(color: Colors.white),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(
                      HomeWislistButtonNavigateEvent(),
                    );
                  },
                  icon: Icon(Icons.favorite_border, color: Colors.white),
                ),
                IconButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(HomeCartButtonNavigateEvent());
                  },
                  icon: Icon(Icons.shopping_bag_outlined, color: Colors.white),
                ),
              ],
            ),
            body: ListView.builder(
              itemCount: successState.products.length,
              itemBuilder: (context, index) {
                return ProductTileWidget(
                  productDataModel: successState.products[index],
                );
              },
            ),
          );
        } else if (state is HomeErrorState) {
          return Scaffold(body: Center(child: Text("Something went wrong")));
        } else {
          return SizedBox();
        }
      },
    );
  }
}
