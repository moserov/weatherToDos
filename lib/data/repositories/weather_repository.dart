import '../../domain/models/weather_model.dart';

class WeatherRepository {
  Future<Weather> getWeather(String city) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    return Weather(city: city, temperature: 22.5, condition: "Partly Cloudy");
  }
}