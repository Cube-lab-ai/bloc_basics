import 'package:flutter_application_1/home_screen/model/grocermodel.dart';

class Cartstate {}

class CartInitialState extends Cartstate {}

class CartInitialSucessState extends Cartstate {
  List<Grocermodel> cartData;
  CartInitialSucessState({required this.cartData});
}
