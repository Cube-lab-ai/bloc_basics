import 'package:flutter/material.dart';
import 'package:flutter_application_3/cartscreen/bloc/cart_bloc.dart';
import 'package:flutter_application_3/homescreen/bloc/homebloc.dart';
import 'package:flutter_application_3/homescreen/presentation/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main()
{
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
        create:(context) => Homebloc(),),
  BlocProvider(
        create:(context) => CartBloc(),),

      ],
        child: MyApp(),
      
      
    )
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: HomeScreen(),
      ),
    );
  }
}