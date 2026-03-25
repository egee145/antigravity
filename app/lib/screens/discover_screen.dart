import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/antigravity_theme.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        painter: AntigravityBackgroundPainter(),
        child: SafeArea(
          child: Stack(
            children: [
              GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! > 300) { 
                    context.pop();
                  }
                },
                child: Center(
                  child: const Text(
                    'Neural Discovery\n(Swipe right to pop)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w200),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
