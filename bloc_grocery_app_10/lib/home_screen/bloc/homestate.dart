import 'package:flutter_application_1/home_screen/model/grocermodel.dart';

abstract class Homestate {}

abstract class HomeActionState extends Homestate {}

class HomeInitialState extends Homestate {}

class HomeLoadingState extends Homestate {}

class HomeLoadedSucessState extends Homestate {
  List<Grocermodel> sucessData;
  HomeLoadedSucessState({required this.sucessData});
}

class HomeCartedActionState extends HomeActionState {}

class HomeNavigateToCartActionState extends HomeActionState {}