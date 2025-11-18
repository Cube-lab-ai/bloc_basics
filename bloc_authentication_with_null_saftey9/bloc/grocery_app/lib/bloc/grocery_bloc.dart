import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:grocery_app/bloc/grocery_event.dart';
import 'package:grocery_app/bloc/grocery_state.dart';
import 'package:grocery_app/data/grocery_data.dart';
import 'package:grocery_app/models/grocery_model.dart';

class GroceryBloc extends Bloc<GroceryEvent, GroceryState> {
  GroceryBloc() : super(GroceryInitialState()) {
    on<GetGrocery>(_getGrocery);
  }

  FutureOr<void> _getGrocery(
    GetGrocery event,
    Emitter<GroceryState> emit,
  ) async {
    emit(GroceryLoadingState());
    await Future.delayed(Duration(seconds: 3));
    emit(
      GroceryInitialSucess(
        GroceryData.groceryProducts.map((e) {
          return ProductDataModel(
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
}
