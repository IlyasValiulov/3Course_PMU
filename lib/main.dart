import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_labworks/data/repositories/kinopoisk_repository.dart';
import 'package:pmu_labworks/presentation/home_page/bloc/bloc.dart';
import 'package:pmu_labworks/presentation/home_page/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
      ),
      home: RepositoryProvider<KinopoiskRepository>(
        lazy: true,
        create: (_) => KinopoiskRepository(),
        child: BlocProvider<HomeBloc>(
          lazy: false,
          create: (context) => HomeBloc(context.read<KinopoiskRepository>()),
          child: const HomePage(),
        ),
      ),
    );
  }
}
