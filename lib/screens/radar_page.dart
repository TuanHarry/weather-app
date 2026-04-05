import 'package:flutter/material.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_app/widgets/modern_card.dart';

/// Màn hình hiển thị bản đồ Ra-đa thời tiết thời gian thực với các lớp phủ dữ liệu.
class RadarPage extends StatelessWidget {
  const RadarPage({super.key});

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
      body: Stack(
        children: [
          // Placeholder for the Map (High Fidelity Image/mock)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              image: const DecorationImage(
                image: NetworkImage("https://images.unsplash.com/photo-1526778548025-fa2f459cd5ce?q=80&w=2666&auto=format&fit=crop"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.blueAccent, BlendMode.overlay),
              ),
            ),
          ),

          // Search inside map
          Positioned(
            top: 30,
            left: 40,
            right: 40,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)],
              ),
              child: Row(
                children: const [
                  Icon(Icons.location_on, color: AppColors.primary, size: 18),
                  SizedBox(width: 12),
                  Text("Search for a city or airport", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                ],
              ),
            ),
          ),

          // Map Control Buttons
          Positioned(
            top: 100,
            left: 40,
            child: Column(
              children: [
                _mapActionButton(Icons.layers),
                const SizedBox(height: 12),
                _mapActionButton(Icons.thermostat),
                const SizedBox(height: 12),
                _mapActionButton(Icons.water_drop),
                const SizedBox(height: 12),
                _mapActionButton(Icons.air),
              ],
            ),
          ),

          // Zoom Controls
          Positioned(
            top: 100,
            right: 40,
            child: Column(
              children: [
                _mapActionButton(Icons.add),
                const SizedBox(height: 4),
                _mapActionButton(Icons.remove),
                const SizedBox(height: 12),
                _mapActionButton(Icons.my_location),
              ],
            ),
          ),

          // Bottom Detail Card
          Positioned(
            bottom: 40,
            left: 40,
            right: 40,
            child: ModernCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("CURRENT RADAR", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1.2)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.blue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text("LIVE", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text("Precipitation", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                  const SizedBox(height: 16),
                  _buildScaleBar(),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _radarMetric("CLOUD COVER", "42%"),
                      _radarMetric("STORM SPEED", "12 mph"),
                      _radarMetric("HUMIDITY", "88%"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapActionButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4)]),
      child: Icon(icon, color: AppColors.primary, size: 20),
    );
  }

  Widget _buildScaleBar() {
    return Column(
      children: [
        Container(
          height: 6,
          decoration: BoxDecoration(
             gradient: const LinearGradient(colors: [Colors.blue, Colors.yellow, Colors.orange, Colors.red]),
             borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("LIGHT", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
            Text("MODERATE", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
            Text("HEAVY", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
            Text("SEVERE", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }

  Widget _radarMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain)),
      ],
    );
  }
}
