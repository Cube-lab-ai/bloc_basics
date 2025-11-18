import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/presentation/screens.dart';
import 'package:flutter_application_1/repository/fetaherweatherdata.dart';
import 'package:flutter_application_1/repository/weahterrepo.dart';
import 'bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    RepositoryProvider(
      create: (context) => WeatherRepository(weatherdata: Fetaherweatherdata()),
      child: BlocProvider(
        create:
            (context) => WeatherBloc(
              weatherrepository: context.read<WeatherRepository>(),
            ),
        child: MyApp(),
      ),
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
    return MaterialApp(home: Scaffold(body: WeatherScreen()));
  }
}
