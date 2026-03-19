import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/di/service_locator.dart';
import '../core/theme/app_theme.dart';
import '../features/lessons/presentation/pages/lessons_page.dart';
import '../features/lessons/presentation/view_models/lessons_cubit.dart';

class HomeworkShowcaseApp extends StatelessWidget {
  const HomeworkShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LessonsCubit>()..initialize(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Домашнее задание 36',
        theme: AppTheme.lightTheme,
        home: const LessonsPage(),
      ),
    );
  }
}
