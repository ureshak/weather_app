import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../models/forecast_model.dart';

class WeatherService {
  Future<Map<String, dynamic>> getCurrentWeather(String city) async {
    final url = "${ApiConstants.baseUrl}?q=$city&appid=${ApiConstants.apiKey}&units=metric";
    final response = await http.get(Uri.parse(url));
    return json.decode(response.body);
  }

  Future<List<Forecast>> getForecast(String city) async {
    final url = "${ApiConstants.forecastUrl}?q=$city&appid=${ApiConstants.apiKey}&units=metric";
    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);
    final List<dynamic> list = data['list'];
    return list.map((e) => Forecast.fromJson(e)).toList();
  }
}
