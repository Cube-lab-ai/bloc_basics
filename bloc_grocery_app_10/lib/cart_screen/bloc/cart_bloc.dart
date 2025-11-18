import 'dart:async';
import 'package:flutter_application_1/cart_screen/bloc/cartevent.dart';
import 'package:flutter_application_1/cart_screen/bloc/cartstate.dart';
import 'package:flutter_application_1/home_screen/model/cartdata.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<Cartevent, Cartstate> {
  CartBloc() : super(CartInitialState()) {
    on<CartInitialSucessEvent>(cartinitialsucessevent);
    on<CartItemRemovedEvent>((event, emit) {
      cartdata.removeWhere((item) => item.id == event.id); // remove by id
      emit(CartInitialSucessState(cartData: List.from(cartdata)));
    });
  }

  FutureOr<void> cartinitialsucessevent(
    CartInitialSucessEvent event,
    Emitter<Cartstate> emit,
  ) {
    emit(CartInitialSucessState(cartData: cartdata));
  }
}
