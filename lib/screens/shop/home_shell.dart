import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/styles/app_text_styles.dart';
import '../cart/bloc/cart_bloc.dart';
import '../shared/data/home_repository.dart';
import '../account/account_page.dart';
import '../cart/cart_page.dart';
import '../explore/explore_page.dart';
import '../favorites/bloc/favorites_bloc.dart';
import '../favorites/favourite_page.dart';
import 'bloc/home_bloc.dart';
import 'shop_tab.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  static const routePath = '/home';

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Check if blocs already exist (from ShellRoute), reuse them if available
    CartBloc? existingCartBloc;
    FavoritesBloc? existingFavoritesBloc;
    
    try {
      existingCartBloc = context.read<CartBloc>();
    } catch (_) {
      // Bloc not found, will create new one
    }
    
    try {
      existingFavoritesBloc = context.read<FavoritesBloc>();
    } catch (_) {
      // Bloc not found, will create new one
    }
    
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
        BlocProvider(
          create: (context) => HomeBloc(
              homeRepository: HomeRepository(),
            )..add(HomeDataRequested())
            // Delay the initial load to prevent blocking UI during build
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   if (mounted) {
            //     bloc.add(const HomeDataRequested());
            //   }
            // });
           
          
        ),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: const [
            ShopTab(),
            ExplorePage(),
            CartPage(),
            FavouritePage(),
            AccountPage(),
          ],
        ),
        bottomNavigationBar: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              elevation: 0,
              selectedItemColor: const Color(0xFF4CAF6D),
              unselectedItemColor: Colors.black54,
              selectedLabelStyle: AppTextStyles.bottomNavSelected,
              unselectedLabelStyle: AppTextStyles.bottomNavUnselected,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.storefront_outlined),
                  activeIcon: Icon(Icons.storefront),
                  label: 'Shop',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search_outlined),
                  activeIcon: Icon(Icons.search),
                  label: 'Explore',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart_outlined),
                  activeIcon: Icon(Icons.shopping_cart),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_border),
                  activeIcon: Icon(Icons.favorite),
                  label: 'Favourite',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Account',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
