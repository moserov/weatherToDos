import 'package:flutter_bloc/flutter_bloc.dart';
import 'weather_event.dart'; // Just a simple 'FetchWeather' class
import 'weather_state.dart';
import '../../data/repositories/weather_repository.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository;

  WeatherBloc(this.repository) : super(WeatherInitial()) {
    on<FetchWeather>((event, emit) async {
      emit(WeatherLoading());
      try {
        final weather = await repository.getWeather("Cologne");
        emit(WeatherLoaded(weather));
      } catch (_) { /* handle error */ }
    });
  }
}