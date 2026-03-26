import 'package:flutter/material.dart';
import '../screens/about_me_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/contact_screen.dart';

class AppRoutes {
  static const aboutMe = '/';
  static const favorites = '/favorites';
  static const contact = '/contact';

  static Map<String, WidgetBuilder> routes = {
    aboutMe: (context) => const AboutMeScreen(),
    favorites: (context) => const FavoritesScreen(),
    contact: (context) => const ContactScreen(),
  };
}
