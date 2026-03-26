import 'package:flutter/material.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF13181B),
      padding: const EdgeInsets.all(12),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(color: Color(0xFF00E054)),
          SizedBox(height: 5),
          Text(
            "© 2026 Angel Daza",
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          SizedBox(height: 3),
          Text(
            "Portafolio Flutter",
            style: TextStyle(color: Color(0xFF00E054), fontSize: 12),
          ),
        ],
      ),
    );
  }
}
