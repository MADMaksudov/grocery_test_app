import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../screens/auth/bloc/auth_bloc.dart';
import '../screens/auth/data/auth_repository.dart';
import '../screens/auth/view/auth_page.dart';
import '../screens/cart/bloc/cart_bloc.dart';
import '../screens/favorites/bloc/favorites_bloc.dart';
import '../screens/shop/bloc/product_bloc.dart';
import '../screens/shared/data/home_repository.dart';
import '../screens/shared/models/product.dart';
import '../screens/shop/home_shell.dart';
import '../screens/shop/product_detail_page.dart';

class AppRouter {
  AppRouter({required AuthRepository authRepository})
    : _authRepository = authRepository;

  final AuthRepository _authRepository;

  late final GoRouter router = GoRouter(
    initialLocation: '/auth',
    redirect: (context, state) async {
      // Use very short timeout and return quickly to prevent blocking
      try {
        final isAuthenticated = await _authRepository.isAuthenticated()
            .timeout(
              const Duration(milliseconds: 500),
              onTimeout: () {
                debugPrint('Auth check timeout in redirect, defaulting to unauthenticated');
                return false;
              },
            );
        
        final location = state.matchedLocation;
        final isAuthPage = location == '/auth';

        // Если пользователь не авторизован и пытается зайти на защищенную страницу
        if (!isAuthenticated && !isAuthPage) {
          return '/auth';
        }

        // Если пользователь авторизован и находится на странице авторизации
        if (isAuthenticated && isAuthPage) {
          return '/home';
        }

        // Если пользователь авторизован и заходит впервые, перенаправляем на home
        if (isAuthenticated && location == '/') {
          return '/home';
        }

        return null; // Разрешаем навигацию
      } catch (e) {
        debugPrint('Error in router redirect: $e');
        // On error, allow navigation to prevent freezing
        // Default to auth page if we can't determine auth status
        final location = state.matchedLocation;
        if (location != '/auth') {
          return '/auth';
        }
        return null;
      }
    },
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Error: ${state.error}'),
      ),
    ),
    routes: [
      GoRoute(
        path: '/auth',
        builder: (context, state) => BlocProvider(
          create: (context) => AuthBloc(authRepository: _authRepository),
          child: const AuthPage(),
        ),
      ),
      ShellRoute(
        builder: (context, state, child) {
          // Provide blocs at shell level so all child routes can access them
          // Check if blocs already exist to avoid duplicates
          CartBloc? existingCartBloc;
          FavoritesBloc? existingFavoritesBloc;
          
          try {
            existingCartBloc = context.read<CartBloc>();
          } catch (_) {}
          
          try {
            existingFavoritesBloc = context.read<FavoritesBloc>();
          } catch (_) {}
          
          return MultiBlocProvider(
            providers: [
              if (existingCartBloc != null)
                BlocProvider.value(value: existingCartBloc)
              else
                BlocProvider(create: (context) => CartBloc()),
              if (existingFavoritesBloc != null)
                BlocProvider.value(value: existingFavoritesBloc)
              else
                BlocProvider(create: (context) => FavoritesBloc()),
            ],
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeShell(),
            routes: [
              GoRoute(
                path: 'product',
                builder: (context, state) {
                  final product = state.extra as Product?;
                  if (product == null) {
                    return const Scaffold(
                      body: Center(child: Text('Product not found')),
                    );
                  }
                  return BlocProvider(
                    create: (context) => ProductBloc(
                      homeRepository: HomeRepository(),
                    ),
                    child: ProductDetailPage(product: product),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      // Keep the old route for backward compatibility
      GoRoute(
        path: ProductDetailPage.routePath,
        builder: (context, state) {
          final product = state.extra as Product?;
          if (product == null) {
            return const Scaffold(
              body: Center(child: Text('Product not found')),
            );
          }
          // Try to get existing blocs from parent context
          CartBloc? cartBloc;
          FavoritesBloc? favoritesBloc;
          
          try {
            cartBloc = context.read<CartBloc>();
          } catch (_) {
            // Bloc not found
          }
          
          try {
            favoritesBloc = context.read<FavoritesBloc>();
          } catch (_) {
            // Bloc not found
          }
          
          return MultiBlocProvider(
            providers: [
              if (cartBloc != null)
                BlocProvider.value(value: cartBloc)
              else
                BlocProvider(create: (context) => CartBloc()),
              if (favoritesBloc != null)
                BlocProvider.value(value: favoritesBloc)
              else
                BlocProvider(create: (context) => FavoritesBloc()),
              BlocProvider(
                create: (context) => ProductBloc(
                  homeRepository: HomeRepository(),
                ),
              ),
            ],
            child: ProductDetailPage(product: product),
          );
        },
      ),
    ],
  );
}
