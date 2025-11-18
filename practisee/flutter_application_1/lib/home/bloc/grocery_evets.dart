import 'package:flutter_application_1/models/data_models.dart';

abstract class GroceryEvets {}

class GroceryInitialEvents extends GroceryEvets {}

class NavigateToCartPageEvents extends GroceryInitialEvents {}

class AddGroceryToCartPageEvents extends GroceryEvets {
  final GroceryDataModels grocerydata;
  AddGroceryToCartPageEvents(this.grocerydata);
}
