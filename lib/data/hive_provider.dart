import 'package:hive/hive.dart';
import '../models/meal.dart';

class HiveProvider {
  static const String boxName = 'meals_box';

  Future<void> saveMeal(Meal meal) async {
    final box = await Hive.openBox<Meal>(boxName);
    await box.put(meal.id, meal);
    await box.close();
  }

  Future<List<Meal>> getAllMeals() async {
    final box = await Hive.openBox<Meal>(boxName);
    final list = box.values.toList().cast<Meal>();
    await box.close();
    return list;
  }

  Future<void> deleteMeal(String id) async {
    final box = await Hive.openBox<Meal>(boxName);
    await box.delete(id);
    await box.close();
  }

  Future<bool> exists(String id) async {
    final box = await Hive.openBox<Meal>(boxName);
    final result = box.containsKey(id);
    await box.close();
    return result;
  }
}
