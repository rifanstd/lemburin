import 'package:get_it/get_it.dart';
import 'package:lemburin/core/databases/app_database.dart';
import 'package:lemburin/features/home/bloc/home_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupInjection() async {
  // core
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // bloc
  getIt.registerFactory<HomeBloc>(() => HomeBloc(getIt<AppDatabase>()));
}
