import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/weather_response.dart';

part 'rest_weather.g.dart';

@RestApi(baseUrl: "https://api.openweathermap.org/data/2.5/")
abstract class RestWeather {
  factory RestWeather(Dio dio, {String baseUrl}) = _RestWeather;

  @GET("weather")
  Future<WeatherResponse> getWeather(
      @Query("q") String city,
      @Query("appid") String apiKey,
      @Query("units") String units,
      @Query("lang") String lang,
      );
}
