import 'package:flutter/material.dart';

class RatingStar extends StatefulWidget {
  final int maxRating;
  const RatingStar({super.key, this.maxRating = 5});

  @override
  State<RatingStar> createState() => _RatingStarState();
}

class _RatingStarState extends State<RatingStar> {
  int currentRating = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(widget.maxRating, (index) {
        return IconButton(
          icon: Icon(
            Icons.star,
            color: index < currentRating ? Colors.amber : Colors.grey,
          ),
          onPressed: () {
            setState(() {
              currentRating = index + 1;
            });
          },
        );
      }),
    );
  }
}
