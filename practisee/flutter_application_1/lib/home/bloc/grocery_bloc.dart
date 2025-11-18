import 'dart:async';

import 'package:flutter_application_1/cart/cartItems/cart_items.dart';
import 'package:flutter_application_1/models/data_models.dart';
import 'package:flutter_application_1/repository/data_provider.dart';
import 'package:flutter_application_1/home/bloc/grocery_evets.dart';
import 'package:flutter_application_1/home/bloc/grocery_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GroceryBloc extends Bloc<GroceryEvets, GroceryState> {
  GroceryBloc() : super(GroceryInitial()) {
    on<NavigateToCartPageEvents>(_navigatetocart);
    on<GroceryInitialEvents>(_gorceryinitial);
    on<AddGroceryToCartPageEvents>(_addgrocery);
  }

  FutureOr<void> _navigatetocart(
    NavigateToCartPageEvents event,
    Emitter<GroceryState> emit,
  ) {
    emit(NavigateToCartState());
  }

  FutureOr<void> _gorceryinitial(
    GroceryInitialEvents event,
    Emitter<GroceryState> emit,
  ) {
    emit(
      GroceryInitialState(
        grocerydata:
            GroceryData.groceryProducts.map((e) {
              return GroceryDataModels(
                id: e['id'],
                name: e['name'],
                description: e['description'],
                price: e['price'],
                imageUrl: e['imageUrl'],
              );
            }).toList(),
      ),
    );
  }

  FutureOr<void> _addgrocery(
    AddGroceryToCartPageEvents event,
    Emitter<GroceryState> emit,
  ) {
    cartItems.add(event.grocerydata);

    emit(CartAddedState(name: event.grocerydata.name));
  }
}
