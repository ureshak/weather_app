import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../data/models/forecast_model.dart';

class ChartScreen extends StatelessWidget {
  final List<Forecast> forecast;

  ChartScreen({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    if (forecast.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Temperature Chart')),
        body: const Center(child: Text('No forecast data available')),
      );
    }

    // Only show **today’s forecast** (next 24 hours)
    final today = DateTime.now().toIso8601String().split('T')[0];
    final todayForecast =
        forecast.where((f) => f.date.startsWith(today)).toList();

    // Create min/max spots for chart
    final minSpots = todayForecast
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.temp))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Today\'s Temperature Chart')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LineChart(
          LineChartData(
            minY: minSpots.map((e) => e.y).reduce((a, b) => a < b ? a : b) - 2,
            maxY: minSpots.map((e) => e.y).reduce((a, b) => a > b ? a : b) + 2,
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 1,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < todayForecast.length) {
                      // Show hour only
                      final time = todayForecast[index].date.split(' ')[1];
                      return Text(time);
                    }
                    return const Text('');
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: minSpots,
                isCurved: true,
                barWidth: 3,
                color: Colors.blue,
                dotData: FlDotData(show: true),
                belowBarData: BarAreaData(show: false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
