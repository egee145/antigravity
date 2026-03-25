import 'package:flutter/material.dart';
import 'router/app_router.dart';
import 'theme/antigravity_theme.dart';

void main() {
  // Impeller is enabled automatically on iOS and macOS in recent Flutter versions.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AntigravityApp());
}

class AntigravityApp extends StatelessWidget {
  const AntigravityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Antigravity',
      debugShowCheckedModeBanner: false,
      theme: AntigravityTheme.darkTheme,
      routerConfig: AppRouter.router,
    );
  }
}
