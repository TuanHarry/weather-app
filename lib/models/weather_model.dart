class Weather {
  final String cityName;
  final double temperature;
  final String mainCondition;
  final double humidity;
  final double windSpeed;
  final double feelsLike;
  final int aqi;
  final String sunrise;
  final String sunset;
  final double visibility;
  final int pressure;
  final int uvIndex;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.mainCondition,
    required this.humidity,
    required this.windSpeed,
    required this.feelsLike,
    required this.aqi,
    required this.sunrise,
    required this.sunset,
    required this.visibility,
    required this.pressure,
    required this.uvIndex,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    // Helper to format timestamps to readable strings
    String formatTime(int timestamp) {
      final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
      return "${date.hour}:${date.minute.toString().padLeft(2, '0')} ${date.hour >= 12 ? 'PM' : 'AM'}";
    }

    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      mainCondition: json['weather'][0]['main'],
      humidity: json['main']['humidity'].toDouble(),
      windSpeed: json['wind']['speed'].toDouble(),
      feelsLike: json['main']['feels_like'].toDouble(),
      aqi: 24, // Mock as it requires a separate API call usually
      sunrise: formatTime(json['sys']['sunrise']),
      sunset: formatTime(json['sys']['sunset']),
      visibility: (json['visibility'] ?? 10000) / 1000.0,
      pressure: json['main']['pressure'],
      uvIndex: 4, // Mock
    );
  }
}
