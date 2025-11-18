import 'package:flutter_application_1/models/weather_model.dart';

abstract class weatherState {}

class WeatherInitialState extends weatherState {}

class WeatherSucessState extends weatherState {
  final WeatherModel weather;
  WeatherSucessState({required this.weather});
}

class WeatherFailureState extends weatherState {
  final String failure;
  WeatherFailureState({required this.failure});
}
