// ui/home/home_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_demo/Controllers/home_controller.dart';
import 'package:weather_demo/Screens/news_data.dart';
import 'package:weather_demo/Screens/weather_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather News Aggregator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => Get.find<HomeController>().refreshData(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Current Weather',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const WeatherCard(),
            const SizedBox(height: 24),
            const Text(
              'News Based on Weather',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const NewsData(),
          ],
        ),
      ),
    );
  }
}