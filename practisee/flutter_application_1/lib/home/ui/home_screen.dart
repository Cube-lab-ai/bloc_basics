import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart/ui/cart.dart';
import 'package:flutter_application_1/home/bloc/grocery_bloc.dart';
import 'package:flutter_application_1/home/bloc/grocery_evets.dart';
import 'package:flutter_application_1/home/bloc/grocery_state.dart';
import 'package:flutter_application_1/widgets/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homes extends StatefulWidget {
  const Homes({super.key});

  @override
  State<Homes> createState() => _HomesState();
}

class _HomesState extends State<Homes> {
  GroceryBloc _groceryBloc = GroceryBloc();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<GroceryBloc>(context).add(GroceryInitialEvents());
  }

  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    _groceryBloc = BlocProvider.of<GroceryBloc>(context);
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
        title: Text(
          'Bloc State Management',
          style: TextStyle(color: Colors.white),
        ),
      ),
      drawer: Customdrawer(),

      body: BlocConsumer<GroceryBloc, GroceryState>(
        bloc: _groceryBloc,
        listenWhen: (previous, current) => current is GroceryAction,
        buildWhen: (previous, current) => current is! GroceryAction,
        builder: (context, state) {
          if (state is GroceryInitialState) {
            return Column(
              children: [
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
        listener: (context, state) {
          if (state is NavigateToCartState) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cart()),
            );
          } else if (state is CartAddedState) {
            String name = state.name;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('$name Carted Sucessfully')));
          }
        },
      ),
    );
  }
}
