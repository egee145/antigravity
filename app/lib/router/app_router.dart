import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/feed/screens/feed_screen.dart';
import '../features/messaging/screens/inbox_screen.dart';
import '../features/messaging/screens/chat_screen.dart';
import '../screens/discover_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => _fadeThroughTransitionPage(
          child: const FeedScreen(),
          state: state,
        ),
      ),
      GoRoute(
        path: '/inbox',
        pageBuilder: (context, state) => _fadeThroughTransitionPage(
          child: const InboxScreen(),
          state: state,
        ),
      ),
      GoRoute(
        path: '/chat/:id',
        pageBuilder: (context, state) => _fadeThroughTransitionPage(
          child: ChatScreen(chatId: state.pathParameters['id']!),
          state: state,
        ),
      ),
      GoRoute(
        path: '/discover',
        pageBuilder: (context, state) => _fadeThroughTransitionPage(
          child: const DiscoverScreen(),
          state: state,
        ),
      ),
    ],
  );

  static CustomTransitionPage _fadeThroughTransitionPage({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeThroughTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          child: child,
        );
      },
    );
  }
}
