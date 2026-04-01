import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/details_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/favorites_screen.dart';

final GoRouter router = GoRouter(
  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('404 - Page Not Found')),
  ),
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return Scaffold(
          body: child,
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _getIndex(state.uri.toString()),
            onTap: (index) {
              if (index == 0) context.go('/');
              if (index == 1) context.go('/favorites');
              if (index == 2) context.go('/cart');
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Fav'),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
            ],
          ),
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/favorites',
          builder: (context, state) => const FavoritesScreen(),
        ),
        GoRoute(
          path: '/cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: '/details/:id',
          builder: (context, state) {
            return DetailsScreen(id: state.pathParameters['id']!);
          },
        ),
      ],
    ),
  ],
);

int _getIndex(String location) {
  if (location.startsWith('/favorites')) return 1;
  if (location.startsWith('/cart')) return 2;
  return 0;
}