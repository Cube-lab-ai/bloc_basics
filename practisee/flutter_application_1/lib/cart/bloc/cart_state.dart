import 'package:flutter_application_1/models/data_models.dart';

class CartState {}

class CartAction extends CartState {}

class CartInitial extends CartState {}

class CartInitialState extends CartState {
  List<GroceryDataModels> grocerydata;
  CartInitialState({required this.grocerydata});
}
