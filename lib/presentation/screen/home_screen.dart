import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/random_meal_bloc/random_meal_bloc.dart';
import '../../logic/random_meal_bloc/random_meal_event.dart';
import '../../logic/random_meal_bloc/random_meal_state.dart';
import '../../presentation/screen/saved_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RandomMealBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Meal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SavedScreen())),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<RandomMealBloc, RandomMealState>(
                  builder: (context, state) {
                    if (state is RandomMealLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is RandomMealError) {
                      return Center(child: Text('Error: ${state.message}'));
                    }
                    if (state is RandomMealLoaded) {
                      final meal = state.meal;
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (meal.thumb.isNotEmpty)
                              Image.network(meal.thumb,
                                  width: double.infinity,
                                  height: 220,
                                  fit: BoxFit.cover),
                            const SizedBox(height: 12),
                            Text(meal.name,
                                style: const TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text('${meal.category} • ${meal.area}'),
                            const SizedBox(height: 12),
                            const Text('Ingredients:',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            ...List.generate(
                              meal.ingredients.length,
                              (i) => Text(
                                  '- ${meal.ingredients[i]}: ${meal.measures[i]}'),
                            ),
                            const SizedBox(height: 12),
                            const Text('Instructions:',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(meal.instructions),
                          ],
                        ),
                      );
                    }
                    return const Text('Press Refresh to load a random meal');
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => bloc.add(FetchRandomMeal()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh'),
                  ),
                  BlocBuilder<RandomMealBloc, RandomMealState>(
                    builder: (context, state) {
                      final canSave = state is RandomMealLoaded && !state.saved;
                      return ElevatedButton.icon(
                        onPressed: canSave
                            ? () => bloc.add(
                                SaveMealEvent((state as RandomMealLoaded).meal))
                            : null,
                        icon: const Icon(Icons.download),
                        label: Text(state is RandomMealLoaded && state.saved
                            ? 'Saved'
                            : 'Download'),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
