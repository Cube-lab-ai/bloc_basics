import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart/bloc/cart_bloc.dart';
import 'package:flutter_application_1/cart/bloc/cart_events.dart';
import 'package:flutter_application_1/cart/bloc/cart_state.dart';
import 'package:flutter_application_1/widgets/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<CartBloc>(context).add(CartInitialEvents());
  }

  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final cartbloc = BlocProvider.of<CartBloc>(context);
    return Scaffold(
      key: _globalKey,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            _globalKey.currentState?.openDrawer();
          },
          icon: Icon(Icons.menu, color: Colors.white),
        ),
        backgroundColor: Colors.black,
        title: Text('Cart Page', style: TextStyle(color: Colors.white)),
      ),
      drawer: Customdrawer(),
      body: BlocConsumer<CartBloc, CartState>(
        listenWhen: (previous, current) => current is CartAction,
        buildWhen: (previous, current) => current is! CartAction,
        builder: (context, state) {
          if (state is CartInitialState) {
            return Column(
              children: [
                if (state.grocerydata.isEmpty)
                  Expanded(
                    flex: 2,

                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_cart_outlined,
                            size: 80,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Your cart is empty',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Looks like you haven\'t added anything yet',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.grocerydata.length,
                    itemBuilder: (context, index) {
                      return ListViewContainer(
                        grocerydata: state.grocerydata[index],
                        name: state.grocerydata[index].name.toString(),
                        imageUrl: state.grocerydata[index].imageUrl.toString(),
                        description:
                            state.grocerydata[index].description.toString(),
                        price: state.grocerydata[index].price.toInt(),
                      );
                    },
                  ),
                ),
              ],
            );
          } else {
            return CircularProgressIndicator();
          }
        },
        listener: (context, state) {},
      ),
    );
  }
}
