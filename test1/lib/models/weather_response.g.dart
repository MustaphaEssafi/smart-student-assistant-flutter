// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherResponse _$WeatherResponseFromJson(Map<String, dynamic> json) =>
    WeatherResponse(
      name: json['name'] as String,
      id: (json['id'] as num).toInt(),
      weather: (json['weather'] as List<dynamic>)
          .map((e) => WeatherInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      main: MainInfo.fromJson(json['main'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WeatherResponseToJson(WeatherResponse instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'weather': instance.weather,
      'main': instance.main,
    };

WeatherInfo _$WeatherInfoFromJson(Map<String, dynamic> json) =>
    WeatherInfo(main: json['main'] as String);

Map<String, dynamic> _$WeatherInfoToJson(WeatherInfo instance) =>
    <String, dynamic>{'main': instance.main};

MainInfo _$MainInfoFromJson(Map<String, dynamic> json) => MainInfo(
  temp: (json['temp'] as num).toDouble(),
  temp_min: (json['temp_min'] as num).toDouble(),
  temp_max: (json['temp_max'] as num).toDouble(),
);

Map<String, dynamic> _$MainInfoToJson(MainInfo instance) => <String, dynamic>{
  'temp': instance.temp,
  'temp_min': instance.temp_min,
  'temp_max': instance.temp_max,
};
