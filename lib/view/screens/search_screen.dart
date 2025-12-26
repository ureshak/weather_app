import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/weather_view_model.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<WeatherViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search City'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔍 Search Input
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter city name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // 🔎 Search Button
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  vm.fetchWeather(_controller.text.trim());
                }
              },
              child: const Text('Search'),
            ),

            const SizedBox(height: 20),

            // ⏳ Loading
            if (vm.isLoading) const CircularProgressIndicator(),

            // 🌤 Weather Result + ⭐ Favorite
            if (!vm.isLoading && vm.weather != null)
              Card(
                elevation: 3,
                child: ListTile(
                  title: Text(
                    vm.weather!.city,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle:
                      Text('${vm.weather!.temperature}°C'),
                  trailing: IconButton(
                    icon: Icon(
                      vm.isFavorite(vm.weather!.city)
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      vm.toggleFavorite(vm.weather!.city);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            vm.isFavorite(vm.weather!.city)
                                ? 'Added to favorites'
                                : 'Removed from favorites',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
