import 'package:flutter_application_1/models/data_models.dart';

abstract class GroceryState {}

class GroceryInitial extends GroceryState {}

class GroceryInitialState extends GroceryState {
  final List<GroceryDataModels> grocerydata;
  GroceryInitialState({required this.grocerydata});
}

class AddGroceryToCartState extends GroceryState {}

class GroceryAction extends GroceryState {}

class NavigateToCartState extends GroceryAction {}

class CartAddedState extends GroceryAction {
  String name;
  CartAddedState({required this.name});
}
