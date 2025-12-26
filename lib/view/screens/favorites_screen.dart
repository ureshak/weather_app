import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/weather_view_model.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final TextEditingController _filterController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<WeatherViewModel>(context);
    List<String> displayed = _filterController.text.isEmpty
        ? vm.favorites
        : vm.filterFavoritesByRegion(_filterController.text);

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _filterController,
              decoration: const InputDecoration(
                  labelText: "Filter by region/country",
                  suffixIcon: Icon(Icons.filter_list)),
              onChanged: (val) {
                setState(() {}); // refresh filtered list
              },
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: displayed.length,
                itemBuilder: (_, index) {
                  final city = displayed[index];
                  return ListTile(
                    leading: const Icon(Icons.location_city),
                    title: Text(city),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.visibility),
                          onPressed: () {
                            vm.fetchWeather(city);
                            Navigator.pop(context);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => vm.deleteFavorite(city),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
