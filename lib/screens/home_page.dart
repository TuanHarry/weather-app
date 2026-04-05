import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_app/widgets/modern_card.dart';
import 'package:weather_app/widgets/weather_detail_item.dart';

/// Trang chủ hiển thị thông tin thời tiết chính, các chỉ số môi trường và phân tích hàng ngày.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _weatherService = WeatherService(openWeatherApiKey);
  Weather? _weather;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
  }

  /// Lấy dữ liệu thời tiết cho thành phố hiện tại hoặc thành phố được chỉ định.
  Future<void> _fetchWeather([String? city]) async {
    setState(() => _isLoading = true);
    try {
      final cityName = city ?? await _weatherService.getCurrentCity();
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Lỗi: ${e.toString()}")),
        );
      }
    }
  }

  void _showSearchDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tìm kiếm thành phố"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Nhập tên thành phố..."),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                _fetchWeather(controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text("Tìm"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _fetchWeather(),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroCard(),
                      const SizedBox(height: 24),
                      _buildMetricsGrid(),
                      const SizedBox(height: 24),
                      _buildAirQualityCard(),
                      const SizedBox(height: 24),
                      _buildDailyInsightCard(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: _showSearchDialog,
          ),
          const Text(
            "Aether",
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    if (_weather == null) {
      return ModernCard(
        height: 280,
        width: double.infinity,
        child: Center(
          child: _isLoading ? const CircularProgressIndicator() : const Text("Không có dữ liệu"),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF64B5F6), Color(0xFF1976D2)],
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1976D2).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "CURRENT ENVIRONMENT",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _weather!.cityName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${_weather!.temperature.round()}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 86,
                      fontWeight: FontWeight.w900,
                      height: 1.0,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      "°C",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
              Lottie.network(
                _getAnimationPath(_weather!.mainCondition),
                width: 120,
                height: 120,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.wb_sunny, color: Colors.white, size: 60);
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wb_sunny, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(
                  _weather!.mainCondition,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "High of ${(_weather!.temperature + 3).round()}° today. Expect clear skies through the evening.",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    if (_weather == null) return const SizedBox();
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        WeatherDetailItem(
          icon: Icons.water_drop_outlined,
          label: "HUMIDITY",
          value: "${_weather!.humidity.round()}%",
          subtitle: "Điểm sương là 12° ngay bây giờ.",
        ),
        WeatherDetailItem(
          icon: Icons.air,
          label: "WIND",
          value: "${_weather!.windSpeed.round()} km/h",
          subtitle: "Gió nhẹ thổi từ hướng Tây Bắc.",
        ),
        WeatherDetailItem(
          icon: Icons.wb_sunny_outlined,
          label: "UV INDEX",
          value: "${_weather!.uvIndex}",
          subtitle: "Chỉ số UV trung bình.",
        ),
        WeatherDetailItem(
          icon: Icons.visibility_outlined,
          label: "VISIBILITY",
          value: "${_weather!.visibility.round()} km",
          subtitle: "Tầm nhìn xa tuyệt vời.",
        ),
      ],
    );
  }

  Widget _buildAirQualityCard() {
    return ModernCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Regional Air Quality",
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      CircleAvatar(radius: 4, backgroundColor: Colors.green),
                      SizedBox(width: 8),
                      Text(
                        "HEALTHY • 24 AQI",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text("Detailed Forecast Map"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyInsightCard() {
    return ModernCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Daily Insight",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Một ngày tuyệt vời cho các hoạt động ngoài trời. Áp suất không khí ổn định ở mức 1014 hPa, dự báo thời tiết tốt sẽ tiếp tục kéo dài.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBackground,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.wb_twilight, color: Color(0xFFFFA000)),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "SUNSET",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _weather?.sunset ?? "7:42 PM",
                      style: const TextStyle(
                        color: AppColors.textMain,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getAnimationPath(String condition) {
    switch (condition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return "https://lottie.host/801a2e37-9d7a-4071-893d-4c5c165d6c82/V3Kx7S7r8U.json";
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return "https://lottie.host/d450125c-06ef-46c5-a6a9-e85d9de7d8d2/YFqY9Nl2Nn.json";
      case 'thunderstorm':
        return "https://lottie.host/8cd76150-1376-4d2c-8d3e-4b4f3b6c6f6f/xxxx.json"; // Update if needed
      case 'snow':
        return "https://assets10.lottiefiles.com/packages/lf20_96py9395.json";
      case 'clear':
        return "https://lottie.host/6ad797b0-7170-4f81-8079-c5c678a1bc40/GvdfKSeh2H.json";
      default:
        return "https://lottie.host/6ad797b0-7170-4f81-8079-c5c678a1bc40/GvdfKSeh2H.json";
    }
  }
}
