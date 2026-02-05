import 'package:hive_ce/hive_ce.dart';
import 'package:savori/feature/meals/data/model/meal.dart';

@GenerateAdapters([AdapterSpec<Meal>()])

part 'hive_adapters.g.dart';
