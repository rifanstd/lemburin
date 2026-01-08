import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:lemburin/core/di/injection.dart';
import 'package:lemburin/features/home/bloc/home_bloc.dart';
import 'package:lemburin/features/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupInjection();
  await initializeDateFormatting('id_ID', null);

  runApp(const LemburinApp());
}

class LemburinApp extends StatelessWidget {
  const LemburinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lemburin',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2196F3)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      themeMode: ThemeMode.light,
      home: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => getIt<HomeBloc>()..add(LoadHomeData(DateTime.now())),
          ),
        ],
        child: const HomePage(),
      ),
      // home: const HomePage(),
    );
  }
}
