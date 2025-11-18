import 'package:flutter/material.dart';
import 'package:flutter_application_3/cartscreen/bloc/cart_bloc.dart';
import 'package:flutter_application_3/cartscreen/bloc/cart_event.dart';
import 'package:flutter_application_3/cartscreen/bloc/cart_state.dart';
import 'package:flutter_application_3/homescreen/bloc/homebloc.dart';
import 'package:flutter_application_3/homescreen/bloc/homeevent.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<CartBloc>().add(CartInitialEvent());

  }
  @override

  
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      
      appBar: AppBar(backgroundColor: Colors.black,title: Text('Cart Page', style: TextStyle(color: Colors.white),),
      
      actions: [
        IconButton(onPressed: (){
          context.read<Homebloc>().add(NavigateToCartPageEvent());
        }, icon: Icon(Icons.card_travel_rounded), color: Colors.white,),
      ],
      
      ),
      body: BlocConsumer<CartBloc, CartState>
      (
        listenWhen: (previous, current) => current is CartActionState,
        buildWhen:(previous, current) => current is !CartActionState,
        builder:(context, state) {
        if (state is CartLoadedSucesState)
        {
          return ListView.builder(
              itemCount: state.cartdata.length,
              itemBuilder:(context, index) {
                print('length of the data');
                return Container(
                  decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(state.cartdata[index].name, style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold) ,),
                        SizedBox(height: 10,),
                        Center(child: Image.network(state.cartdata[index].imageurl, width:200, height: 200,)),
                        SizedBox(height: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: 
                          [
                            Text('price ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
                            Text(state.cartdata[index].price.toString())
                          ],
                        ),
                        SizedBox(height: 3,), 

                        Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),), 
                        SizedBox(height: 2,), 

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: 
                          [
                            Text(state.cartdata[index].description),
                            IconButton(onPressed: (){
                              context.read<Homebloc>().add(AddToCartPageEvent(data: state.cartdata[index], itemType: state.cartdata[index].name));
                            }, icon: Icon(Icons.add))
                          ],
                        ),

                      ],
                    ),
                  ),
                );
            },
          );
        }
        else
        {
          return Center(
            child: const CircularProgressIndicator(),
          );
        }
      }, listener:(context, state) {
       
      },),
    );
  }
}


