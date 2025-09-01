import '../api_provider.dart';
import '../hive_provider.dart';
import '../../models/meal.dart';

class MealRepository {
  final ApiProvider apiProvider;
  final HiveProvider hiveProvider;

  MealRepository({required this.apiProvider, required this.hiveProvider});

  Future<Meal> getRandomMeal() => apiProvider.fetchRandomMeal();
  Future<void> saveMeal(Meal meal) => hiveProvider.saveMeal(meal);
  Future<List<Meal>> getSavedMeals() => hiveProvider.getAllMeals();
  Future<void> deleteMeal(String id) => hiveProvider.deleteMeal(id);
  Future<bool> exists(String id) => hiveProvider.exists(id);
}
