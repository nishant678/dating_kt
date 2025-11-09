import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/kt_logo.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF4A148C), // Deep purple at top
              const Color(0xFF6A1B9A), // Purple
              const Color(0xFF7B1FA2), // Lighter purple
              const Color(0xFFE91E63), // Pink-red at horizon
              const Color(0xFFFF6B6B), // Warm red-pink
            ],
            stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
          ),
        ),
        child:
            // Content overlay
            SafeArea(
              child: Column(
                children: [
                  // KT Logo at top
                  Padding(
                    padding: const EdgeInsets.only(top: 40.0),
                    child: Center(child: KTLogo(size: 80)),
                  ),
                  const Spacer(),
                  // Bottom section with text and arrow
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 24,
                      right: 30,
                      bottom: 40,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // DATE WITH CLASS text
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'DATE',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: 'serif',
                                letterSpacing: 1,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                'WITH CLASS',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFamily: 'serif',
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Arrow button
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.login);
                          },
                          child: const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

// Custom painter for city lights
class CityLightsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.orange.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    // Draw city lights as small circles
    final random = List.generate(30, (index) => index);
    for (var i in random) {
      final x = (i * 23.7) % size.width;
      final y = size.height - (i * 17.3) % (size.height * 0.5);
      canvas.drawCircle(Offset(x, y), 2, paint);
    }

    // Draw some vertical structures (buildings/poles)
    final buildingPaint = Paint()
      ..color = Colors.black.withOpacity(0.4)
      ..style = PaintingStyle.fill;

    for (var i = 0; i < 8; i++) {
      final x = (i * size.width / 7) + 20.0;
      final height = 20.0 + (i % 3) * 15.0;
      canvas.drawRect(
        Rect.fromLTWH(x, size.height - height, 3.0, height),
        buildingPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom painter for couple silhouette
class CoupleSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    final path = Path();

    // Man on the left (simplified silhouette)
    // Head
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width * 0.3, size.height * 0.2),
        radius: size.width * 0.08,
      ),
    );

    // Body
    path.addRect(
      Rect.fromLTWH(
        size.width * 0.25,
        size.height * 0.3,
        size.width * 0.15,
        size.height * 0.5,
      ),
    );

    // Woman on the right (simplified silhouette)
    // Head
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width * 0.7, size.height * 0.2),
        radius: size.width * 0.08,
      ),
    );

    // Body
    path.addRect(
      Rect.fromLTWH(
        size.width * 0.65,
        size.height * 0.3,
        size.width * 0.15,
        size.height * 0.5,
      ),
    );

    // Connecting/embracing area
    path.addRect(
      Rect.fromLTWH(
        size.width * 0.4,
        size.height * 0.3,
        size.width * 0.2,
        size.height * 0.3,
      ),
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
