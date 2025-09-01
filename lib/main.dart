import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models/meal.dart';
import 'data/api_provider.dart';
import 'data/hive_provider.dart';
import 'data/repositories/meal_repository.dart';
import 'logic/random_meal_bloc/random_meal_bloc.dart';
import 'logic/random_meal_bloc/random_meal_event.dart';
import 'presentation/screen/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(MealAdapter());
  await Hive.openBox<Meal>(HiveProvider.boxName);
  final repo = MealRepository(
    apiProvider: ApiProvider(),
    hiveProvider: HiveProvider(),
  );

  runApp(MyApp(repo: repo));

  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final MealRepository repo;
  const MyApp({required this.repo, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repo,
      child: BlocProvider(
        create: (_) => RandomMealBloc(repository: repo)..add(FetchRandomMeal()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Random Meal Demo',
          theme: ThemeData(primarySwatch: Colors.green),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
