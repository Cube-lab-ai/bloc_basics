import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/home_screen/bloc/homeevent.dart';
import 'package:flutter_application_1/home_screen/bloc/homestate.dart';
import 'package:flutter_application_1/home_screen/model/cartdata.dart';
import 'package:flutter_application_1/home_screen/model/grocermodel.dart';
import 'package:flutter_application_1/home_screen/model/grocerydata.dart';

class Homebloc extends Bloc<Homeevent, Homestate> {
  Homebloc() : super(HomeInitialState()) {
    on<HomeInitialEvent>(homeinitialevent);
    on<HomeAddtoCartButtonClickedEvent>(homeADDToCartEvent);
    on<HomeNavigateToCartButtonClickedEvent>(homenavigatetocart);
  }

  FutureOr<void> homenavigatetocart(event, emit) {
    emit(HomeNavigateToCartActionState());
  }

  FutureOr<void> homeADDToCartEvent(
    HomeAddtoCartButtonClickedEvent event, // Explicitly type event
    Emitter<Homestate> emit,
  ) {
    cartdata.add(event.data);
    emit(HomeCartedActionState());
  }

  FutureOr<void> homeinitialevent(event, emit) {
    emit(
      HomeLoadedSucessState(
        sucessData:
            GroceryData.groceryProducts.map((item) {
              return Grocermodel(
                id: item['id'],
                name: item['name'],
                description: item['description'],
                price: item['price'].toDouble(), // ensure price is a double
                imageUrl: item['imageUrl'],
              );
            }).toList(),
      ),
    );
  }
}
