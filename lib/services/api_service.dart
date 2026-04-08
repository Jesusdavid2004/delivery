import '../config/env_config.dart';

/// Centraliza TODAS las llamadas HTTP. Controllers usan este servicio.
class ApiService {
  final String _baseUrl = EnvConfig.apiUrl;
  String get baseUrl => _baseUrl;

  Future<List<Map<String, dynamic>>> fetchProducts() async {
    // TODO: implementar con el package http
    // final r = await http.get(Uri.parse('$_baseUrl/products'));
    return [];
  }

  Future<bool> placeOrder(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<bool> processPayment(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}