import 'dart:async';

import 'package:flutter_application_1/cart/bloc/cart_events.dart';
import 'package:flutter_application_1/cart/bloc/cart_state.dart';
import 'package:flutter_application_1/cart/cartItems/cart_items.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvents, CartState> {
  CartBloc() : super(CartInitial()) {
    on<CartInitialEvents>(_cartinitial);
  }

  FutureOr<void> _cartinitial(
    CartInitialEvents event,
    Emitter<CartState> emit,
  ) {
    emit(CartInitialState(grocerydata: cartItems));
  }
}
