import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_app/widgets/modern_card.dart';
import 'package:weather_app/widgets/weather_detail_item.dart';

/// Màn hình hiển thị dự báo chi tiết theo giờ (24h) và theo ngày (7 ngày).
class ForecastPage extends StatelessWidget {
  const ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text("Aether", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.search, color: AppColors.primary), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.settings_outlined, color: AppColors.primary), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "SAN FRANCISCO, CA",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1.2),
            ),
            const SizedBox(height: 8),
            const Text(
              "Forecast Details",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textMain),
            ),
            const SizedBox(height: 16),
            
            // Current summary
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                   const Icon(Icons.cloud, color: AppColors.primary, size: 20),
                   const SizedBox(width: 12),
                   Text("Mostly Cloudy • 68°F", style: TextStyle(color: AppColors.textMain, fontWeight: FontWeight.bold, fontSize: 13)),
                ],
              ),
            ),

            const SizedBox(height: 32),
            _sectionHeader("Hourly Breakdown", "NEXT 24 HOURS"),
            const SizedBox(height: 16),
            _buildHourlyList(),

            const SizedBox(height: 32),
            _sectionHeader("7-Day Forecast", "NEXT 10 DAYS"),
            const SizedBox(height: 16),
            _buildWeeklyForecast(),

            const SizedBox(height: 32),
            _buildBottomMetrics(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
          child: Text(action, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary)),
        ),
      ],
    );
  }

  Widget _buildHourlyList() {
    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 8,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final isNow = index == 0;
          return ModernCard(
            width: 85,
            color: isNow ? AppColors.primary : Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(isNow ? "NOW" : "${index * 2} PM", style: TextStyle(color: isNow ? Colors.white70 : AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
                Lottie.network(
                   isNow ? "https://lottie.host/6ad797b0-7170-4f81-8079-c5c678a1bc40/GvdfKSeh2H.json" : "https://lottie.host/801a2e37-9d7a-4071-893d-4c5c165d6c82/V3Kx7S7r8U.json",
                   width: 32, height: 32,
                   errorBuilder: (context, error, stackTrace) {
                     return Icon(
                       isNow ? Icons.wb_sunny : Icons.cloud,
                       size: 24,
                       color: isNow ? Colors.white : AppColors.primary,
                     );
                   },
                ),
                Text("${68 - index}°", style: TextStyle(color: isNow ? Colors.white : AppColors.textMain, fontSize: 18, fontWeight: FontWeight.w900)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildWeeklyForecast() {
    return ModernCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _weeklyRow("Today", Icons.wb_sunny, 72, 54),
          const Divider(height: 32, color: AppColors.scaffoldBackground),
          _weeklyRow("Tuesday", Icons.cloud, 70, 52),
          const Divider(height: 32, color: AppColors.scaffoldBackground),
          _weeklyRow("Wednesday", Icons.water_drop, 64, 50),
          const Divider(height: 32, color: AppColors.scaffoldBackground),
          _weeklyRow("Thursday", Icons.cloudy_snowing, 68, 55),
          const Divider(height: 32, color: AppColors.scaffoldBackground),
          _weeklyRow("Friday", Icons.wb_sunny, 74, 58),
        ],
      ),
    );
  }

  Widget _weeklyRow(String day, IconData icon, int high, int low) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(day, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMain))),
        Icon(icon, color: AppColors.primary, size: 20),
        const Spacer(),
        _tempBar(low, high),
        const SizedBox(width: 16),
        Text("$high°", style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.textMain)),
        const SizedBox(width: 8),
        Text("$low°", style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _tempBar(int low, int high) {
    return Container(
      width: 80,
      height: 4,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            right: 10,
            top: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.blue, Colors.orange]),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomMetrics() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: const [
        WeatherDetailItem(icon: Icons.water_drop_outlined, label: "HUMIDITY", value: "42%"),
        WeatherDetailItem(icon: Icons.visibility_outlined, label: "VISIBILITY", value: "10 mi"),
        WeatherDetailItem(icon: Icons.compress, label: "PRESSURE", value: "1012 mb"),
        WeatherDetailItem(icon: Icons.wb_sunny_outlined, label: "UV INDEX", value: "Low 2"),
      ],
    );
  }
}
