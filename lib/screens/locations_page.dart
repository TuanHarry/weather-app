import 'package:flutter/material.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_app/widgets/modern_card.dart';

/// Màn hình quản lý các địa điểm đã lưu, cho phép tìm kiếm và xem nhanh thời tiết các thành phố.
class LocationsPage extends StatelessWidget {
  const LocationsPage({super.key});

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
            _buildSearchBar(),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Saved Locations", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                TextButton(
                  onPressed: () {},
                  child: const Text("Edit List", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _cityCard("New York", "10:42 AM", 24, "Cloudy", "https://images.unsplash.com/photo-1496442226666-8d4d0e62e3e9?q=80&w=2670&auto=format&fit=crop"),
            const SizedBox(height: 16),
            _cityCard("Tokyo", "11:42 PM", 18, "Clear", "https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?q=80&w=2688&auto=format&fit=crop"),
            const SizedBox(height: 16),
            _cityCard("London", "03:42 PM", 14, "Light Rain", "https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=2670&auto=format&fit=crop"),
            const SizedBox(height: 16),
            _cityCard("Paris", "04:42 PM", 22, "Sunny", "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?q=80&w=2673&auto=format&fit=crop"),
            const SizedBox(height: 16),
            _cityCard("Sydney", "01:42 AM", 19, "Mostly Clear", "https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=2670&auto=format&fit=crop"),
            const SizedBox(height: 24),
            _buildAddNewCity(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Row(
        children: const [
          Icon(Icons.location_on, color: AppColors.primary, size: 20),
          SizedBox(width: 12),
          Text("Search for a city or airport", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _cityCard(String city, String time, int temp, String condition, String imageUrl) {
    return Container(
      height: 120,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.3), BlendMode.darken),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(city, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Text(time, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$temp°", style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Icon(_getConditionIcon(condition), color: Colors.white, size: 14),
                  const SizedBox(width: 8),
                  Text(condition, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddNewCity() {
    return ModernCard(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.scaffoldBackground, borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.add, color: AppColors.primary),
            ),
            const SizedBox(height: 12),
            const Text("Add New City", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMain)),
          ],
        ),
      ),
    );
  }

  IconData _getConditionIcon(String condition) {
    if (condition.contains("Rain")) return Icons.water_drop;
    if (condition.contains("Cloudy")) return Icons.cloud;
    if (condition.contains("Clear")) return Icons.wb_sunny;
    return Icons.wb_sunny;
  }
}
