import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart/ui/cart.dart';
import 'package:flutter_application_1/home/bloc/grocery_bloc.dart';
import 'package:flutter_application_1/home/bloc/grocery_evets.dart';
import 'package:flutter_application_1/home/ui/home_screen.dart';
import 'package:flutter_application_1/models/data_models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Customdrawer extends StatelessWidget {
  const Customdrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: EdgeInsets.all(0.8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 161, 161, 161),
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 161, 161, 161),
                    Color.fromARGB(255, 208, 207, 207),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      'https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&w=600',
                    ), // Placeholder image
                  ),
                  SizedBox(width: 15),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, Rahman!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Rahman@gmail.com',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            ListTile(
              title: Text('Home Page'),
              leading: Icon(Icons.home),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Homes()),
                );
              },
            ),
            Divider(),
            ListTile(
              title: Text('Cart Page'),
              leading: Icon(Icons.shopping_cart),
              onTap: () {
                Navigator.pop(context); // 👈 Closes the drawer first
                Future.delayed(Duration(milliseconds: 250), () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Cart()),
                  );
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ListViewContainer extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String description;
  final int price;
  final GroceryDataModels? grocerydata;

  const ListViewContainer({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.price,
    this.grocerydata,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<GroceryBloc>(context);

    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          ListTile(
            subtitle: Image.network(height: 100, width: 100, imageUrl),

            contentPadding: EdgeInsets.all(10),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(description),
                ],
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\$ $price', style: TextStyle(fontWeight: FontWeight.bold)),
              IconButton(
                onPressed: () {
                  bloc.add(AddGroceryToCartPageEvents(grocerydata!));
                },
                icon: Icon(Icons.add_shopping_cart),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
