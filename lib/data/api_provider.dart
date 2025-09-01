import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class ApiProvider {
  static const String randomUrl =
      'https://www.themealdb.com/api/json/v1/1/random.php';

  Future<Meal> fetchRandomMeal() async {
    final uri = Uri.parse(randomUrl);
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final Map<String, dynamic> body = json.decode(res.body);
      final List meals = body['meals'] ?? [];
      if (meals.isNotEmpty) {
        return Meal.fromJson(meals[0]);
      }
      throw Exception('No meal found');
    } else {
      throw Exception('Failed to fetch meal: ${res.statusCode}');
    }
  }
}
