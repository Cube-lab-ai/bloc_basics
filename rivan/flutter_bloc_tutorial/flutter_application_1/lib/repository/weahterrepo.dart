import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/weather_model.dart';
import 'package:flutter_application_1/repository/fetaherweatherdata.dart';

class WeatherRepository {
  Fetaherweatherdata weatherdata;
  WeatherRepository({required this.weatherdata});

  Future<WeatherModel> getWeatherData() async {
    try {
      final response = await weatherdata.getWeatherData();
      final result = json.decode(response);
      if (result['cod'] == '200') {
        return WeatherModel.fromMap(result);
      } else {
        throw result;
      }
    } catch (e) {
      throw e;
    }
  }
}
