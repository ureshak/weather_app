import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/weather_view_model.dart';

class ForecastScreen extends StatelessWidget {
  final String city;

  ForecastScreen({super.key, required this.city}); // ✅ constructor

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<WeatherViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Forecast - $city')),
      body: vm.forecast.isEmpty
          ? const Center(child: Text('No forecast data'))
          : ListView.builder(
              itemCount: vm.forecast.length,
              itemBuilder: (_, index) {
                final f = vm.forecast[index];
                return ListTile(
                  leading: Image.network(
                      'https://openweathermap.org/img/wn/${f.icon}@2x.png'),
                  title: Text('${f.temp.toStringAsFixed(1)}°C - ${f.description}'),
                  subtitle: Text(f.date),
                );
              },
            ),
    );
  }
}
