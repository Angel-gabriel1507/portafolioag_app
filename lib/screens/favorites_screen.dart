import 'package:flutter/material.dart';
import '../widgets/custom_footer.dart';
import '../widgets/rating_star.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: const Text(
          "Conoce y califica mi Hall of fame personal",
          textAlign: TextAlign.center,
          overflow: TextOverflow.visible,
          maxLines: 2,
          softWrap: true,
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle("Top 3 Películas"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FavoriteImage("assets/Movie1.jpg"),
                FavoriteImage("assets/Movie2.jpg"),
                FavoriteImage("assets/Movie3.jpg"),
              ],
            ),
            SizedBox(height: 10),
            RatingStar(),

            SizedBox(height: 30),

            SectionTitle("Top 3 Actores"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FavoriteImage("assets/Actor1.jpg"),
                FavoriteImage("assets/Actor2.jpg"),
                FavoriteImage("assets/Actor3.jpg"),
              ],
            ),
            SizedBox(height: 10),
            RatingStar(),

            SizedBox(height: 30),

            SectionTitle("Top 3 Artistas"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FavoriteImage("assets/artista1.jpg"),
                FavoriteImage("assets/artista2.jpg"),
                FavoriteImage("assets/Artista3.jpg"),
              ],
            ),
            SizedBox(height: 10),
            RatingStar(),

            SizedBox(height: 30),

            SectionTitle("Top 3 Snacks"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FavoriteImage("assets/Snack1.jpg"),
                FavoriteImage("assets/Snack2.jpg"),
                FavoriteImage("assets/Snack3.jpg"),
              ],
            ),
            SizedBox(height: 10),
            RatingStar(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomFooter(),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF00E054),
      ),
    );
  }
}

class FavoriteImage extends StatelessWidget {
  final String path;
  const FavoriteImage(this.path, {super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(path, width: 100, height: 150, fit: BoxFit.cover);
  }
}
