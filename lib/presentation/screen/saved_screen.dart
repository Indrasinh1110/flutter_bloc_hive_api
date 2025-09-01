import 'package:flutter/material.dart';
import '../../data/hive_provider.dart';
import '../../data/repositories/meal_repository.dart';
import '../../data/api_provider.dart';
import '../../models/meal.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({Key? key}) : super(key: key);

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final repo =
      MealRepository(apiProvider: ApiProvider(), hiveProvider: HiveProvider());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Meals')),
      body: FutureBuilder<List<Meal>>(
        future: repo.getSavedMeals(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snap.data ?? [];
          if (list.isEmpty) {
            return const Center(child: Text('No saved meals yet'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final meal = list[i];
              return ListTile(
                leading: meal.thumb.isNotEmpty
                    ? Image.network(meal.thumb,
                        width: 60, height: 60, fit: BoxFit.cover)
                    : null,
                title: Text(meal.name),
                subtitle: Text('${meal.category} • ${meal.area}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await repo.deleteMeal(meal.id);
                    setState(() {});
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
