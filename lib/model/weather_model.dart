

class WeatherModel {
  final String city;
  final double temperature;
  final String condition;
  final String icon;

  WeatherModel({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.icon,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['location']['name'],
      temperature: json['current']['temp_c'].toDouble(),
      condition: json['current']['condition']['text'],
      icon: "https:${json['current']['condition']['icon']}",
    );
  }
}
