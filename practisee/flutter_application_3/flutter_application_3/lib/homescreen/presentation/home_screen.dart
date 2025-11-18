import 'package:flutter/material.dart';
import 'package:flutter_application_3/cartscreen/screen/cartpage.dart';
import 'package:flutter_application_3/homescreen/bloc/homebloc.dart';
import 'package:flutter_application_3/homescreen/bloc/homeevent.dart';
import 'package:flutter_application_3/homescreen/bloc/homestate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<Homebloc>().add(HomeInitialEvent());
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      
      appBar: AppBar(backgroundColor: Colors.black,title: Text('Grocery App', style: TextStyle(color: Colors.white),),
      
      actions: [
        IconButton(onPressed: (){
          context.read<Homebloc>().add(NavigateToCartPageEvent());
        }, icon: Icon(Icons.card_travel_rounded), color: Colors.white,),
      ],
      
      ),
      body: BlocConsumer<Homebloc, Homestate>
      (
        listenWhen: (previous, current) => current is HomeActionState,
        buildWhen:(previous, current) => current is !HomeActionState,
        builder:(context, state) {
        if (state is HomeLoadedSucessState)
        {
          return ListView.builder(
              itemCount: state.data.length,
              itemBuilder:(context, index) {
                print('length of the data');
                print(state.data.length);
                return Container(
                  decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(state.data[index].name, style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold) ,),
                        SizedBox(height: 10,),
                        Center(child: Image.network(state.data[index].imageurl, width:200, height: 200,)),
                        SizedBox(height: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: 
                          [
                            Text('price ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
                            Text(state.data[index].price.toString())
                          ],
                        ),
                        SizedBox(height: 3,), 

                        Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),), 
                        SizedBox(height: 2,), 

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: 
                          [
                            Text(state.data[index].description),
                            IconButton(onPressed: (){

                              context.read<Homebloc>().add(AddToCartPageEvent(data: state.data[index], itemType: state
                              .data[index].name));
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
        if (state is HomeSucessState)
        {
          ScaffoldMessenger.of(context).showSnackBar( SnackBar(duration: Duration(milliseconds: 10), content: Text(state.message.toString())));
        }
        else if(state is HomeFailureState)
        {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(duration: Duration(milliseconds: 10), content: Text(state.message.toString())));
        }
        else if(state is NavigateToCartPageState)
        {
          Navigator.push(context, MaterialPageRoute( builder:(context) => Cartpage(),));
        }
        else if(state is HomeCartedState){
          ScaffoldMessenger.of(context).showSnackBar( SnackBar(duration: Duration(milliseconds: 10), content: Text(state.message.toString())));

        }
      },),
    );
  }
}