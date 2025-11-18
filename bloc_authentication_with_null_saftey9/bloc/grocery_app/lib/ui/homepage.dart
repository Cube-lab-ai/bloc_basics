import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_app/bloc/grocery_bloc.dart';
import 'package:grocery_app/bloc/grocery_event.dart';
import 'package:grocery_app/bloc/grocery_state.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    GroceryBloc _bloc = GroceryBloc();

    return Scaffold(
      body: BlocBuilder<GroceryBloc, GroceryState>(
        bloc: _bloc,
        builder: (context, state) {
          if (state is GroceryLoadingState) {
            {
              return CircularProgressIndicator();
            }
          }
          if (state is GroceryInitialSucess) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: state.productmodel.length,
                    itemBuilder: (context, index) {
                      final product =
                          state.productmodel[index]; // Get the current product
                      return ListTile(
                        title: Text(product.name), // Show product name
                        subtitle: Text(product.description), // Optional
                        trailing: Text(
                          '\$${product.price.toStringAsFixed(2)}',
                        ), // Optional
                      );
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    _bloc.add(GetGrocery());
                  },
                  child: Text('load data'),
                ),
              ],
            );
          } else {
            return Column(
              children: [
                Text('initial'),
                ElevatedButton(
                  onPressed: () {
                    _bloc.add(GetGrocery());
                  },
                  child: Text('load data'),
                ),
              ],
            );
            ;
          }
        },
      ),
    );
  }
}
