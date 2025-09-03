// controllers/home_controller.dart
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:weather_demo/Model/news_model.dart';
import 'package:weather_demo/Model/weather_model.dart';
import 'package:weather_demo/Services/news_services.dart';
import 'package:weather_demo/Services/weather_services.dart';
class HomeController extends GetxController {
  final WeatherService _weatherService = WeatherService();
  final NewsService _newsService = NewsService();

  var weather = WeatherModel(
    city: '',
    temperature: 0,
    condition: '',
    humidity: 0,
    windSpeed: 0,
    iconCode: '',
  ).obs;

  var newsList = <NewsModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Get weather by location
      final position = await _getCurrentLocation();
      final weatherData = await _weatherService.getWeatherByLocation(
        position.latitude,
        position.longitude,
      );
      weather.value = weatherData;

      // Get news based on weather
      final newsData = await _getNewsBasedOnWeather(weatherData);
      newsList.value = newsData;
    } catch (e) {
      errorMessage.value = 'Failed to load data: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<Position> _getCurrentLocation() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      return await Geolocator.getCurrentPosition();
    } else {
      throw Exception('Location permission denied');
    }
  }

  Future<List<NewsModel>> _getNewsBasedOnWeather(WeatherModel weatherData) async {
    String query = '';
    final temp = weatherData.temperature;

    if (temp < 10) {
      // Cold weather - show depressing and tragedy news
      query = 'depressing OR tragedy';
    } else if (temp > 25) {
      // Hot weather - show fear and danger news
      query = 'fear OR danger';
    } else {
      // Warm weather - show positive news
      query = 'winning OR positivity OR happiness';
    }

    return await _newsService.getNews(query: query);
  }

  void refreshData() {
    fetchData();
  }
}