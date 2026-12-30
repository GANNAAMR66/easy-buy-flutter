import '../auth/auth_session.dart';
import 'package:flutter/material.dart';
import 'package:easy_buy_flutter/injection.dart';
import 'package:easy_buy_flutter/features/home/home_screen.dart';
import 'package:easy_buy_flutter/features/cart_profile/cart_screen.dart';
import 'package:easy_buy_flutter/features/cart_profile/profile_screen.dart';

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeScreen(),
      buildAddProductScreen(),
      ValueListenableBuilder(
  valueListenable: AuthSession.instance.cartItems,
  builder: (_, items, __) => CartScreen(
    items: items,
    onCartChanged: () => AuthSession.instance.notifyCartChanged(),
  ),
),
      ValueListenableBuilder<ThemeMode>(
  valueListenable: AuthSession.instance.themeMode,
  builder: (_, mode, __) => ProfileScreen(
    isDarkMode: mode == ThemeMode.dark,
    onDarkModeChanged: (v) => AuthSession.instance.toggleDarkMode(v),
  ),
),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}



