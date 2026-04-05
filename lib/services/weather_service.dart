import 'dart:convert';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

/// Dịch vụ xử lý các tương tác với OpenWeather API và định vị vị trí người dùng.
class WeatherService {
  static const _baseUrl = 'http://api.openweathermap.org/data/2.5/weather';
  final String apiKey;

  WeatherService(this.apiKey);

  /// Lấy thông tin thời tiết dựa trên tên thành phố.
  Future<Weather> getWeather(String cityName) async {
    final response = await http
        .get(Uri.parse('$_baseUrl?q=$cityName&appid=$apiKey&units=metric'));

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Không thể tải dữ liệu thời tiết');
    }
  }

  /// Lấy tên thành phố hiện tại dựa theo GPS của thiết bị.
  Future<String> getCurrentCity() async {
    // Kiểm tra và yêu cầu quyền truy cập vị trí
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // Lấy tọa độ hiện tại với cài đặt mới nhất tránh lỗi deprecated
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100,
    );
    
    Position position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings);

    // Chuyển đổi tọa độ thành danh sách thông tin địa chỉ
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    // Trích xuất tên thành phố từ địa chỉ đầu tiên tìm được
    String? city = placemarks[0].locality;

    return city ?? "Hanoi";
  }
}
