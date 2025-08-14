import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/model/weather_model.dart';


class WeatherController {
  final String _apiKey = 'cc27b8016e414cdd87f94827252407';

  Future<WeatherModel> fetchWeatherByCity(String city) async {
    final url = Uri.parse('https://api.weatherapi.com/v1/current.json?key=$_apiKey&q=$city');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  Future<WeatherModel> fetchWeatherByLocation() async {
    final position = await  _getPosition();
    final url = Uri.parse('https://api.weatherapi.com/v1/current.json?key=$_apiKey&q=${position.latitude},${position.longitude}');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }
Future<Position> _getPosition() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception("Location services are disabled. Please enable them in settings.");
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception("Location permission denied by user.");
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception("Location permissions are permanently denied. Please enable them from app settings.");
  }

  return await Geolocator.getCurrentPosition();
}
}

