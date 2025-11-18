import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter_application_3/cartscreen/bloc/cart_event.dart';
import 'package:flutter_application_3/cartscreen/bloc/cart_state.dart';
import 'package:flutter_application_3/cartscreen/model/cartmodel.dart';

class CartBloc extends Bloc<CartEvent, CartState>{
  CartBloc() : super(CartInitialState()){
    on<CartInitialEvent>(cartinitialevent);
  }

  FutureOr<void> cartinitialevent(event, emit){
    emit(CartLoadedSucesState(cartdata: cartmodel));
  }
}