import 'package:flutter/material.dart';

/// Centralized text styles for the entire application
class AppTextStyles {
  AppTextStyles._();

  // Navigation Bar Styles
  static const TextStyle bottomNavSelected = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12,
  );

  static const TextStyle bottomNavUnselected = TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 12,
  );

  // Header Styles
  static const TextStyle headlineSmallBold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle headlineSmallSemiBold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle titleLargeBold = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle titleLargeSemiBold = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle productCardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Color(0xff181725),
  );

  static const TextStyle titleMediumSemiBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle cardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Color(0xff181725),
  );

  static const TextStyle titleMediumBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  // Body Text Styles
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle cartItemUnit = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Color(0xff7C7C7C),
  );
  static const TextStyle bodyMediumSecondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static TextStyle bodyMediumSecondaryOpacity = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.black.withOpacity(0.6),
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );

  static TextStyle productCardUnit = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Color(0xff7C7C7C),
  );

  static const TextStyle productCardPrice = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Color(0xff181725),
  );

  // Label Styles
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle labelLargeSecondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Price Styles
  static const TextStyle pricePrimary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Color(0xFF4CAF6D),
  );

  static const TextStyle cartPricePrimary = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Color(0xFF181725),
  );

  static const TextStyle pricePrimaryLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: Color(0xFF4CAF6D),
  );
  static const TextStyle productDetailPrice = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: Color(0xFF181725),
  );

  // Button Styles
  static const TextStyle buttonPrimary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle cartCheckOutButton = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Color(0xffFCFCFC),
  );

  // Link Styles
  static const TextStyle linkPrimary = TextStyle(
    color: Color(0xFF4CAF6D),
    fontWeight: FontWeight.w600,
  );

  // Badge Styles
  static const TextStyle discountBadge = TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle quantityBadge = TextStyle(
    color: Colors.white,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle cartQuantity = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    color: Color(0xFF181725),
  );

  // Location Styles
  static const TextStyle locationText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  // Hero Card Styles
  static const TextStyle heroTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static const TextStyle heroSubtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Search Hint Style
  static TextStyle searchHint = TextStyle(color: Colors.black.withOpacity(0.4));

  // Account Item Style
  static TextStyle accountItem({Color? textColor}) {
    return TextStyle(color: textColor, fontWeight: FontWeight.w500);
  }

  // Switcher Button Style
  static TextStyle switcherButton({required bool isActive}) {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: isActive ? const Color(0xFF151C16) : Colors.black45,
    );
  }

  // Empty State Styles
  static TextStyle emptyStateTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.normal,
    color: Colors.black.withOpacity(0.5),
  );
}
