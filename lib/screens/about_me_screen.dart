import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../widgets/custom_footer.dart';

class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Oye toca el menu"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'favorites') {
                Navigator.pushNamed(context, AppRoutes.favorites);
              } else if (value == 'contact') {
                Navigator.pushNamed(context, AppRoutes.contact);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'favorites', child: Text("Favorites")),
              const PopupMenuItem(value: 'contact', child: Text("Contacto")),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(
                'assets/photo_2026-03-25_03-10-57.jpg',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Angel",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Hola soy Angel, tengo 20 años estudio\n Ing de sistemas.\nMe gusta programar y actualmente\n estoy aprendiendo flutter.",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 52),

            Card(
              color: const Color(0xFF13181B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Image.asset("assets/album.jpg", height: 190),
                  const SizedBox(height: 10),
                  Text(
                    "Ye - Kanye West",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "\"I hate being Bi-Polar, it's awesome\"",
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomFooter(),
    );
  }
}
