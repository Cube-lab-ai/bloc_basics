import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/bloc/bloc.dart';
import 'package:flutter_application_1/bloc/event.dart';
import 'package:flutter_application_1/bloc/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherBloc, weatherState>(
        builder: (context, state) {
          if (state is WeatherSucessState) {
            return Column(children: [Text(state.weather.currentSky)]);
          } else if (state is WeatherFailureState) {
            return Column(children: [Text(state.failure)]);
          } else {
            return Column(
              children: [
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<WeatherBloc>().add(WeatherFetchEvent());
                    },
                    child: Text('Fetch Weather'),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
