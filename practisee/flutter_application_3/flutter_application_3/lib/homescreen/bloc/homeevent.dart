import 'package:flutter_application_3/homescreen/models/grocery_model.dart';

abstract class Homeevent {}

class HomeInitialEvent extends Homeevent {}

class NavigateToCartPageEvent extends Homeevent {}

class AddToCartPageEvent  extends Homeevent {
  GroceryModel data; 
  String itemType; 
  AddToCartPageEvent({required this.data, required this.itemType});

}