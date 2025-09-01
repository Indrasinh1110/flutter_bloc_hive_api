import 'package:flutter_bloc/flutter_bloc.dart';
import 'random_meal_event.dart';
import 'random_meal_state.dart';
import '../../data/repositories/meal_repository.dart';

class RandomMealBloc extends Bloc<RandomMealEvent, RandomMealState> {
  final MealRepository repository;

  RandomMealBloc({required this.repository}) : super(RandomMealInitial()) {
    on<FetchRandomMeal>(_onFetch);
    on<SaveMealEvent>(_onSave);
  }

  Future<void> _onFetch(FetchRandomMeal event, Emitter emit) async {
    emit(RandomMealLoading());
    try {
      final meal = await repository.getRandomMeal();
      final isSaved = await repository.exists(meal.id);
      emit(RandomMealLoaded(meal, saved: isSaved));
    } catch (e) {
      emit(RandomMealError(e.toString()));
    }
  }

  Future<void> _onSave(SaveMealEvent event, Emitter emit) async {
    if (state is RandomMealLoaded) {
      try {
        await repository.saveMeal(event.meal);
        emit(RandomMealLoaded(event.meal, saved: true));
      } catch (e) {
        emit(RandomMealError(e.toString()));
      }
    }
  }
}
