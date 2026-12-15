import 'package:flutter/material.dart';

// Coral primary with a muted wasabi secondary for the Sushi Orbit palette.
const primaryColor = Color(0xFFB9513D);
const primaryLight = Color(0xFFD47461);
const primaryDark = Color(0xFF963C2E);

// 🟠 Secondary Colors
const secondaryColor = Color(0xFF77864A);
const secondaryLight = Color(0xFF91A15F);
const secondaryDark = Color(0xFF5C6937);

// ⚪ Neutral Colors
const backgroundColor = Color(0xFFF6F2E9); // Warm rice-paper background
const surfaceColor = Color(0xFFFFFFFF); // White surface
const cardColor = Color(0xFFFAFAFA); // Off-white for cards

// 📝 Text Colors
const textPrimary = Color(0xFF212121); // Dark text
const textSecondary = Color(0xFF757575); // Gray text
const textHint = Color(0xFFBDBDBD); // Light gray for hints

// ✅ Status Colors
const successColor = Color(0xFF4CAF50); // Green
const warningColor = Color(0xFFFF9800); // Orange
const errorColor = Color(0xFFF44336); // Red
const infoColor = Color(0xFF2196F3); // Blue

// 🎯 Accent Colors
const accentGold = Color(0xFFFFB300); // For ratings/stars
const accentPurple = Color(0xFF9C27B0); // Optional accent

// 🌑 Dark Mode Colors (bonus!)
const darkBackground = Color(0xFF121212);
const darkSurface = Color(0xFF1E1E1E);
const darkCard = Color(0xFF2C2C2C);

// 💡 Utility Function: Get color with opacity
Color getColorWithOpacity(Color color, double opacity) {
  return color.withOpacity(opacity);
}

// 🎨 Gradient Definitions
const primaryGradient = LinearGradient(
  colors: [primaryColor, primaryLight],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const cardGradient = LinearGradient(
  colors: [Color(0xFFFFFFFF), Color(0xFFF5F5F5)],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
