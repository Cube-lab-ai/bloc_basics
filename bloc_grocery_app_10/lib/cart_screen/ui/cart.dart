import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart_screen/bloc/cart_bloc.dart';
import 'package:flutter_application_1/cart_screen/bloc/cartevent.dart';
import 'package:flutter_application_1/cart_screen/bloc/cartstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<CartBloc>(context).add(CartInitialSucessEvent());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: BlocConsumer<CartBloc, Cartstate>(
          builder: (context, state) {
            if (state is CartInitialSucessState) {
              return ListView.builder(
                itemCount: state.cartData.length,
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
                          state.cartData[index].name,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Center(
                          child: Image.network(
                            state.cartData[index].imageUrl,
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
                                  state.cartData[index].id.toString(),
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  state.cartData[index].description.toString(),
                                ),
                              ],
                            ),

                            IconButton(
                              onPressed: () {
                                context.read<CartBloc>().add(
                                  CartItemRemovedEvent(
                                    id: state.cartData[index].id,
                                  ),
                                );
                              },
                              icon: CircleAvatar(
                                backgroundColor: Colors.black,
                                child: Icon(Icons.delete, color: Colors.white),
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
          listener: (context, state) {},
        ),
      ),
    );
  }
}
