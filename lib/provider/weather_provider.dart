import 'package:flutter/material.dart';
import 'package:weather_app/controller/weather_controller.dart';
import 'package:weather_app/model/weather_model.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherController _controller = WeatherController();
  WeatherModel? weather;
  bool isLoading = false;
  String? error;

  Future<void> getWeatherByCity(String city) async {
    _setLoading(true);
    try {
      weather = await _controller.fetchWeatherByCity(city);
      error = null;
    } catch (e) {
      error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> getWeatherByLocation() async {
    _setLoading(true);
    try {
      weather = await _controller.fetchWeatherByLocation();
      error = null;
    } catch (e) {
      error = e.toString();
    }
    _setLoading(false);
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
