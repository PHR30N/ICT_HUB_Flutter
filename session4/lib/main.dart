import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session4/app/routing/app_router.dart';
import 'package:session4/presentaion/cubit/app_theme_cubit.dart';
import 'package:session4/presentaion/cubit/app_theme_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return BlocProvider(
      create: (context) => AppThemeCubit(),
      child: BlocBuilder<AppThemeCubit, AppThemeState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
      title: 'E-commerce App',
      theme: state.isDark ? ThemeData.dark() : ThemeData.light(),
      routerConfig: AppRouter.appRouter,
    );
  }
      ));}
}
