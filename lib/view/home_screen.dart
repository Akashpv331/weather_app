import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/provider/weather_provider.dart';
import 'package:weather_app/view/widgets/shimmer_widget.dart';


class HomeScreen extends StatelessWidget {
  final cityController = TextEditingController();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title:  Center(child: Text("Weather App")),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: "Enter city name",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    final city = cityController.text.trim();
                    if (city.isNotEmpty) {
                      provider.getWeatherByCity(city);
                    }
                  },
                ),
              ),
            ),
             SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
                provider.getWeatherByLocation();
              },
              icon:  Icon(Icons.my_location),
              label:  Text("Use Current Location"),
            ),
             SizedBox(height: 20),

           
            if (provider.isLoading)
            buildShimmer()

            
            else if (provider.error != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        provider.error!,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              )

            
            else if (provider.weather != null)
              Column(
                children: [
                  Text(
                    provider.weather!.city,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Image.network(provider.weather!.icon, width: 80),
                  Text(
                    "${provider.weather!.temperature}°C",
                    style: const TextStyle(fontSize: 40),
                  ),
                  Text(
                    provider.weather!.condition,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }
}
