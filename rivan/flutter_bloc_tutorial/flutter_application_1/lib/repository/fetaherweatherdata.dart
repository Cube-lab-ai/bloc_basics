import 'package:flutter_application_1/secrets/key.dart';
import 'package:http/http.dart' as http;

class Fetaherweatherdata {
  Future<String> getWeatherData() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=Chennai&APPID=$openWeatherAPIKey',
        ),
      );
      if (response.statusCode == 200) {
        return response.body;
      } else {
        throw response.body;
      }
    } catch (e) {
      return e.toString();
    }
  }
}
