import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter_application_3/cartscreen/model/cartmodel.dart';
import 'package:flutter_application_3/homescreen/bloc/homeevent.dart';
import 'package:flutter_application_3/homescreen/bloc/homestate.dart';
import 'package:flutter_application_3/homescreen/models/grocery_data.dart';
import 'package:flutter_application_3/homescreen/models/grocery_model.dart';

class Homebloc extends Bloc<Homeevent, Homestate>{

  Homebloc() : super(HomeInitialState()){
    on<HomeInitialEvent>(initialevent);
    on<NavigateToCartPageEvent>(navigatetocartpage);
    on<AddToCartPageEvent>(addtocartpagevent);

  }

  FutureOr<void> addtocartpagevent(AddToCartPageEvent event, emit){
    print(event.itemType);
    emit(HomeCartedState(message: "${event.itemType} Carted"));

    cartmodel.add(event.data);
  }

  FutureOr<void> navigatetocartpage(event, emit){
    emit(NavigateToCartPageState()); 
  }

  FutureOr<void> initialevent(event, emit){
    try {

      final data = GroceryData.groceryProducts.map((result){
        return GroceryModel(
          id: result['id'],
          name: result['name'], 
          description: result['description'],
          price: result['price'], 
          imageurl: result['imageUrl']
          );
      }).toList();

      emit(HomeLoadedSucessState(data: data));
      emit(HomeSucessState(message: 'loadded sucessfully'));

      
    } catch (e) {
      emit(HomeFailureState(message: e.toString()));
    }
  }
}