import 'package:grocery_app/models/grocery_model.dart';

class GroceryState {}

class GroceryInitialState extends GroceryState {}

class GroceryLoadingState extends GroceryState {}

class GroceryInitialSucess extends GroceryState {
  List<ProductDataModel> productmodel = [];
  GroceryInitialSucess(this.productmodel);
}
