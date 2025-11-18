import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart_screen/bloc/cart_bloc.dart';
import 'package:flutter_application_1/home_screen/bloc/homebloc.dart';
import 'package:flutter_application_1/home_screen/ui/home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(BlocProvider(create: (context) => Homebloc(), child: MyApp()));
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => Homebloc()),
        BlocProvider(create: (context) => CartBloc()),
      ],
      child: MyApp(),
    ),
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
      home: Scaffold(body: Home()),
    );
  }
}
