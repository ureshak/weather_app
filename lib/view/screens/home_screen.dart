import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/weather_view_model.dart';
import 'search_screen.dart';
import 'favorites_screen.dart';
import 'forecast_screen.dart';
import 'chart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<WeatherViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1️⃣ Search City Weather
            ElevatedButton.icon(
              icon: const Icon(Icons.search),
              label: const Text('Search City Weather'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SearchScreen()),
                );
              },
            ),
            const SizedBox(height: 10),

            // 2️⃣ View Forecast
            ElevatedButton.icon(
              icon: const Icon(Icons.list),
              label: const Text('View Forecast'),
              onPressed: () {
                if (vm.weather != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ForecastScreen(city: vm.weather!.city),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please search a city first!')),
                  );
                }
              },
            ),
            const SizedBox(height: 10),

            // 3️⃣ Favorites ✅ FIXED (Provider-based)
            ElevatedButton.icon(
              icon: const Icon(Icons.favorite),
              label: const Text('Favorites'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FavoritesScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),

            // 4️⃣ Weather Alert
            if (vm.getWeatherAlert() != null)
              Card(
                color: Colors.red[200],
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    vm.getWeatherAlert()!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 10),

            // 5️⃣ Temperature Chart
            ElevatedButton.icon(
              icon: const Icon(Icons.show_chart),
              label: const Text('Temperature Chart'),
              onPressed: () {
                if (vm.forecast.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ChartScreen(forecast: vm.forecast),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please search a city first!')),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
