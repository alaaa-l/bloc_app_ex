import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_app_test/data/cart_items.dart';
import 'package:bloc_app_test/data/grocery_data.dart';
import 'package:bloc_app_test/data/wishlist_items.dart';
import 'package:bloc_app_test/features/home/models/home_product_data_model.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>(homeInitialEvent);
    on<HomeWislistButtonNavigateEvent>(homeWislistButtonNavigateEvent);
    on<HomeCartButtonNavigateEvent>(homeCartButtonNavigateEvent);
    on<HomeProductWishlistButtonClickedEvent>(
      homeProductWishlistButtonClickedEvent,
    );
    on<HomeProductCartButtonClickedEvent>(homeProductCartButtonClickedEvent);
  }
  FutureOr<void> homeInitialEvent(
    HomeInitialEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 3));
    emit(
      HomeLoadedSuccessState(
        products: GroceryData.groceryProducts
            .map(
              (e) => ProductDataModel(
                id: e['id'],
                name: e['name'],
                price: (e['price'] as num).toDouble(),
                imageUrl: e['imageUrl'],
                description: e['description'],
              ),
            )
            .toList(),
      ),
    );
  }

  FutureOr<void> homeWislistButtonNavigateEvent(
    HomeWislistButtonNavigateEvent event,
    Emitter<HomeState> emit,
  ) {
    print("Wishlist nav clicked");
    emit(HomeNavigateToWishlistPageActionState());
  }

  FutureOr<void> homeCartButtonNavigateEvent(
    HomeCartButtonNavigateEvent event,
    Emitter<HomeState> emit,
  ) {
    print("Cart nav clicked");
    emit(HomeNavigateToCartPageActionState());
  }

  FutureOr<void> homeProductWishlistButtonClickedEvent(
    HomeProductWishlistButtonClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    print("Wishlist product clicked");
    wishlistItems.add(event.clickedProduct);
    emit(HoomeProductItemWishlistedActionState());
  }

  FutureOr<void> homeProductCartButtonClickedEvent(
    HomeProductCartButtonClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    print("Cart product clicked");
    cartItems.add(event.clickedProduct);
    emit(HomeProductItemAddedToCartActionState());
  }
}
