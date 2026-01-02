import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:test1/models/weather_response.dart';
import 'package:test1/services/rest_weather.dart';
import '../widgets/app_drawer.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  late RestWeather api;
  Future<WeatherResponse>? weather;
  final TextEditingController cityController = TextEditingController(text: "Paris");

  @override
  void initState() {
    super.initState();
    api = RestWeather(Dio());
    _fetchWeather(cityController.text);
  }

  void _fetchWeather(String city) {
    setState(() {
      weather = api.getWeather(
        city,
        "d1c67704f35a14487bbf7f2ae6400b30", // API key
        "metric",
        "fr",
      );
    });
  }

  Future<void> _refresh() async {
    _fetchWeather(cityController.text);
    await weather;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Météo actuelle",
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        backgroundColor: theme.colorScheme.primary,
        centerTitle: true,
      ),
      drawer: const AppDrawer(), // إذا عندك Drawer مشترك
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔹 input city
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cityController,
                    decoration: InputDecoration(
                      labelText: "Entrer une ville",
                      labelStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: theme.colorScheme.secondary,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                  onPressed: () => _fetchWeather(cityController.text),
                  child: const Text("Rechercher"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 weather info
            Expanded(
              child: FutureBuilder<WeatherResponse>(
                future: weather,
                builder: (context, snap) {
                  if (snap.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                    );
                  }

                  if (snap.hasError) {
                    return Center(
                      child: Text(
                        "Erreur: ${snap.error}",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    );
                  }

                  final data = snap.data;
                  if (data == null) {
                    return Center(
                      child: Text(
                        "Aucune donnée météo",
                        style: theme.textTheme.bodyLarge,
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: theme.colorScheme.primary,
                    onRefresh: _refresh,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        Card(
                          color: theme.colorScheme.surface,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "🌆 ${data.name}",
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "☁️ ${data.weather[0].main}",
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "🌡️ Température: ${data.main.temp}°C",
                                  style: theme.textTheme.bodyLarge,
                                ),
                                Text(
                                  "🔽 Min: ${data.main.temp_min}°C",
                                  style: theme.textTheme.bodyMedium,
                                ),
                                Text(
                                  "🔼 Max: ${data.main.temp_max}°C",
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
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
