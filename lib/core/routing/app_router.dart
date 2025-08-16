import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:findoc/features/auth/presentation/screens/login_screen.dart';
import 'package:findoc/features/gallery/presentation/screens/home_screen.dart';
import 'package:findoc/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:findoc/features/gallery/data/gallery_repository.dart';

class AppRouter {
  static const login = '/login';
  static const home = '/home';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (ctx) => BlocProvider(
            create: (ctx) =>
                GalleryBloc(GalleryRepository())..add(GalleryRequested()),
            child: const HomeScreen(),
          ),
        );
      case login:
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
