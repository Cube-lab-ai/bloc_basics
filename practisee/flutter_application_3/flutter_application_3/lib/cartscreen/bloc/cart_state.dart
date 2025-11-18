import 'package:flutter_application_3/homescreen/models/grocery_model.dart';

abstract class CartState {}

abstract class CartActionState extends CartState {}

class CartInitialState extends CartState {}

class CartLoadedSucesState extends CartState {
  List<GroceryModel> cartdata; 
  CartLoadedSucesState({required this.cartdata});
}