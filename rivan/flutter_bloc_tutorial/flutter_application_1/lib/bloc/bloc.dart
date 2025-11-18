import 'package:flutter_application_1/bloc/event.dart';
import 'package:flutter_application_1/bloc/state.dart';
import 'package:flutter_application_1/repository/weahterrepo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';

class WeatherBloc extends Bloc<WeatherEvent, weatherState> {
  WeatherRepository weatherrepository;
  WeatherBloc({required this.weatherrepository})
    : super(WeatherInitialState()) {
    on<WeatherFetchEvent>((event, emit) async {
      try {
        print('triggered');
        final getweather = await weatherrepository.getWeatherData();
        emit(WeatherSucessState(weather: getweather));
      } catch (e) {
        emit(WeatherFailureState(failure: e.toString()));
      }
    });
  }
}
