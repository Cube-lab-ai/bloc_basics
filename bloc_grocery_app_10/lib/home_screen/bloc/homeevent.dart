import 'package:flutter_application_1/home_screen/model/grocermodel.dart';

abstract class Homeevent {}

class HomeInitialEvent extends Homeevent {}

class HomeAddtoCartButtonClickedEvent extends Homeevent {
  final Grocermodel data;
  HomeAddtoCartButtonClickedEvent({required this.data});
}

class HomeNavigateToCartButtonClickedEvent extends Homeevent {}