import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'themes/app_themes.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portafolio',
      theme: AppThemes.darkTheme,
      initialRoute: AppRoutes.aboutMe,
      routes: AppRoutes.routes,
    );
  }
}
