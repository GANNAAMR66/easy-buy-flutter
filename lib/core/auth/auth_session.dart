import 'package:flutter/material.dart';
import '../../features/cart_profile/cart_item.dart';

class AuthSession {
  AuthSession._();
  static final AuthSession instance = AuthSession._();

  final ValueNotifier<String> userName = ValueNotifier<String>('Guest');
  final ValueNotifier<String> userEmail = ValueNotifier<String>('');
  final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);
  final ValueNotifier<List<CartItem>> cartItems = ValueNotifier<List<CartItem>>([]);

  void setUserFromMe(dynamic me, {String? fallbackEmail}) {
    if (me is Map) {
      final name = (me['fullName'] ?? me['name'] ?? me['userName'])?.toString().trim();
      final email = (me['email'])?.toString().trim();
      if (name != null && name.isNotEmpty) userName.value = name;
      if (email != null && email.isNotEmpty) {
        userEmail.value = email;
      } else if (fallbackEmail != null && fallbackEmail.isNotEmpty) {
        userEmail.value = fallbackEmail;
      }
    } else if (fallbackEmail != null && fallbackEmail.isNotEmpty) {
      userEmail.value = fallbackEmail;
    }
  }

  void addProductToCart(dynamic product, {int quantity = 1, String? selectedColor}) {
    final safeQty = quantity < 1 ? 1 : quantity;
    final rawId = (product.id ?? product.name ?? product.title ?? 'item').toString();
    final id = rawId.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_');
    final title = (product.title ?? product.name ?? 'Product').toString();
    final baseSubtitle = (product.category ?? product.subtitle ?? '').toString();
    final subtitle = (selectedColor != null && selectedColor.trim().isNotEmpty)
        ? (baseSubtitle.isNotEmpty ? '$baseSubtitle • $selectedColor' : selectedColor)
        : baseSubtitle;
    final price = ((product.price ?? 0) as num).toDouble();

    String image = 'assets/images/Amber Claw Clip.jpg';
    try {
      if (product.image != null && product.image.toString().trim().isNotEmpty) {
        image = product.image.toString();
      }
    } catch (_) {
      try {
        if (product.images != null && (product.images as List).isNotEmpty) {
          image = product.images.first.toString();
        }
      } catch (_) {}
    }

    final current = List<CartItem>.from(cartItems.value);
    final idx = current.indexWhere((e) => e.id == id && e.subtitle == subtitle);
    if (idx >= 0) {
      current[idx].quantity += safeQty;
    } else {
      current.add(
        CartItem(
          id: id,
          title: title,
          subtitle: subtitle,
          price: price,
          image: image,
          quantity: safeQty,
        ),
      );
    }
    cartItems.value = current;
  }

  void notifyCartChanged() {
    cartItems.value = List<CartItem>.from(cartItems.value);
  }

  void toggleDarkMode(bool isDark) {
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  void logout() {
    userName.value = 'Guest';
    userEmail.value = '';
    cartItems.value = [];
  }
}

