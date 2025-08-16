import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:findoc/core/routing/app_router.dart';
import 'package:findoc/core/theme/app_theme.dart';
import 'package:findoc/features/auth/data/auth_repository.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(create: (_) => AuthRepository()),
      ],
      child: MaterialApp(
        title: 'Findoc',
        theme: AppTheme.light,
        debugShowCheckedModeBanner: false,
        initialRoute: AppRouter.login,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
