import 'package:flutter_application_3/homescreen/models/grocery_model.dart';

abstract class Homestate {}

abstract class HomeActionState extends Homestate {}

class HomeCartedState extends HomeActionState{
  String message; 
  HomeCartedState({required this.message});
}

class HomeInitialState extends Homestate {}

class HomeLoadedSucessState extends Homestate {
   List<GroceryModel> data; 
  HomeLoadedSucessState({required this.data});
}

class HomeSucessState extends HomeActionState {
  String message; 
  HomeSucessState({required this.message});
}

class HomeFailureState extends HomeActionState
{
  String message; 
  HomeFailureState({required this.message});
}

class NavigateToCartPageState extends HomeActionState {}