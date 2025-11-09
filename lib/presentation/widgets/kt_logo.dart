import 'package:flutter/material.dart';

class KTLogo extends StatelessWidget {
  final double? size;

  const KTLogo({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size ?? 80,
      height: size ?? 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'K',
              style: TextStyle(
                color: const Color(0xFF6A1B9A), // Purple for K
                fontWeight: FontWeight.bold,
                fontSize: (size ?? 80) * 0.35,
              ),
            ),
            Text(
              'T',
              style: TextStyle(
                color: const Color(0xFF9C27B0), // Lighter purple for T
                fontWeight: FontWeight.bold,
                fontSize: (size ?? 80) * 0.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


