import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final iconSize = size.width * 0.08;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: size.width * 0.20,
              height: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [Color(0xFF9E9E9E), Color(0x409E9E9E)],
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "Or continue with",
                style: TextStyle(
                  color: Color(0xFF7A7A7A),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            Container(
              width: size.width * 0.20,
              height: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xFF9E9E9E), Color(0x409E9E9E)],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/google.png",
              width: iconSize,
              height: iconSize,
            ),
            SizedBox(width: size.width * 0.05),
            Image.asset(
              "assets/images/apple.png",
              width: iconSize,
              height: iconSize,
            ),
            SizedBox(width: size.width * 0.05),
            Image.asset(
              "assets/images/facebook.png",
              width: iconSize,
              height: iconSize,
            ),
          ],
        ),
      ],
    );
  }
}
