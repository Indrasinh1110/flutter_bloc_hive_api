import '../../models/meal.dart';

abstract class RandomMealEvent {}

class FetchRandomMeal extends RandomMealEvent {}

class SaveMealEvent extends RandomMealEvent {
  final Meal meal;
  SaveMealEvent(this.meal);
}
