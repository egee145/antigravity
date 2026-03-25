import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/antigravity_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        painter: AntigravityBackgroundPainter(),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Zero-Gravity Feed',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w200),
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () {
                    context.push('/discover');
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      'Explore Deep Space',
                      style: TextStyle(fontWeight: FontWeight.w300),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
