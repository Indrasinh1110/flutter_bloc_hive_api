import '../../models/meal.dart';

abstract class RandomMealState {}

class RandomMealInitial extends RandomMealState {}

class RandomMealLoading extends RandomMealState {}

class RandomMealLoaded extends RandomMealState {
  final Meal meal;
  final bool saved;
  RandomMealLoaded(this.meal, {this.saved = false});
}

class RandomMealError extends RandomMealState {
  final String message;
  RandomMealError(this.message);
}
