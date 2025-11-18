import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart_screen/ui/cart.dart';
import 'package:flutter_application_1/home_screen/bloc/homebloc.dart';
import 'package:flutter_application_1/home_screen/bloc/homeevent.dart';
import 'package:flutter_application_1/home_screen/bloc/homestate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    context.read<Homebloc>().add(HomeInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              context.read<Homebloc>().add(
                HomeNavigateToCartButtonClickedEvent(),
              );
            },
            icon: Icon(Icons.card_travel_outlined),
          ),
        ],
        backgroundColor: Colors.black,
        title: Text(
          'Grocery App',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
      body: BlocConsumer<Homebloc, Homestate>(
        buildWhen: (previous, current) => current is! HomeActionState,
        listenWhen: (previous, current) => current is HomeActionState,
        builder: (context, state) {
          if (state is HomeLoadedSucessState) {
            return ListView.builder(
              itemCount: state.sucessData.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.sucessData[index].name,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Center(
                        child: Image.network(
                          state.sucessData[index].imageUrl,
                          width: 200,
                          height: 200,
                        ),
                      ),
                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                state.sucessData[index].id.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 10),
                              Text(
                                state.sucessData[index].description.toString(),
                              ),
                            ],
                          ),

                          IconButton(
                            onPressed: () {
                              BlocProvider.of<Homebloc>(context).add(
                                HomeAddtoCartButtonClickedEvent(
                                  data: state.sucessData[index],
                                ),
                              );
                            },
                            icon: CircleAvatar(
                              backgroundColor: Colors.black,
                              child: Icon(
                                Icons.card_travel_outlined,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          } else {
            return CircularProgressIndicator();
          }
        },
        listener: (context, state) {
          if (state is HomeCartedActionState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Cart Added')));
          } else if (state is HomeNavigateToCartActionState) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartScreen()),
            );
          }
        },
      ),
    );
  }
}
