// Archivo: lib/core/config/theme/app_theme_config.dart
import 'package.flutter/material.dart';
import 'package:manuel_navarro/core/config/theme/app_theme.dart';

// --- 1. Modelo de Datos para la Configuración del Tema ---
class AppThemeConfig {
  final String themeName;
  final ThemeData lightTheme;
  final ThemeData darkTheme;
  final String? logoAsset; // Path al logo principal del tema
  final String? lottieAsset; // Path a la animación Lottie del tema

  const AppThemeConfig({
    required this.themeName,
    required this.lightTheme,
    required this.darkTheme,
    this.logoAsset,
    this.lottieAsset,
  });
}

// --- 2. Definiciones Base (Colores y Tema) ---
const Color _primaryLight = Color(0xFF0052D4);
const Color _primaryDark = Color(0xFF4098FF);
const Color _scaffoldDark = Color(0xFF0A0A0A);
const String _fontFamily = 'Oxanium';

// Tema base que ambos modos (light/dark) compartirán
final _baseTheme = ThemeData(
  fontFamily: _fontFamily,
  useMaterial3: true,
  appBarTheme: const AppBarTheme(
    centerTitle: false,
    elevation: 0,
    backgroundColor: Colors.transparent,
  ),
);

// --- 3. Definición del Mapa de Temas ---
final Map<AppTheme, AppThemeConfig> appThemeConfigMap = {
  // --- Tema Neutral (Default) ---
  AppTheme.neutral: AppThemeConfig(
    themeName: 'Neutral',
    lightTheme: _baseTheme.copyWith(
      brightness: Brightness.light,
      primaryColor: _primaryLight,
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light(
        primary: _primaryLight,
        secondary: _primaryLight,
        surface: Colors.white,
        background: Colors.white,
      ),
    ),
    darkTheme: _baseTheme.copyWith(
      brightness: Brightness.dark,
      primaryColor: _primaryDark,
      scaffoldBackgroundColor: _scaffoldDark,
      colorScheme: const ColorScheme.dark(
        primary: _primaryDark,
        secondary: _primaryDark,
        surface: _scaffoldDark,
        background: _scaffoldDark,
      ),
    ),
  ),

  // --- Tema Flutter ---
  AppTheme.flutter: AppThemeConfig(
    themeName: 'Flutter',
    logoAsset: 'assets/images/logos/flutter.png',
    lottieAsset: 'assets/animations/flutter_lottie.json',
    lightTheme: _baseTheme.copyWith(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF0175C2),
      scaffoldBackgroundColor: const Color(0xFFF0F8FF), // Azul muy claro
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF0175C2),
        secondary: Color(0xFF02569B),
        surface: Colors.white,
        background: Color(0xFFF0F8FF),
      ),
    ),
    darkTheme: _baseTheme.copyWith(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF40C4FF),
      scaffoldBackgroundColor: const Color(0xFF001E30), // Azul oscuro
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF40C4FF),
        secondary: Color(0xFF0D47A1),
        surface: Color(0xFF001E30),
        background: Color(0xFF001E30),
      ),
    ),
  ),

  // --- Tema Supabase ---
  AppTheme.supabase: AppThemeConfig(
    themeName: 'Supabase',
    logoAsset: 'assets/images/logos/supabase.png',
    lottieAsset: 'assets/animations/supabase_lottie.json',
    lightTheme: _baseTheme.copyWith(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF3ECF8E),
      scaffoldBackgroundColor: const Color(0xFFF4FBF7), // Verde muy claro
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF3ECF8E),
        secondary: Color(0xFF2EAB7C),
        surface: Colors.white,
        background: Color(0xFFF4FBF7),
      ),
    ),
    darkTheme: _baseTheme.copyWith(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF3ECF8E),
      scaffoldBackgroundColor: const Color(0xFF0A1811), // Verde oscuro
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF3ECF8E),
        secondary: Color(0xFF287D5C),
        surface: Color(0xFF0A1811),
        background: Color(0xFF0A1811),
      ),
    ),
  ),

  // --- Tema Riverpod ---
  AppTheme.riverpod: AppThemeConfig(
    themeName: 'Riverpod',
    logoAsset: 'assets/images/logos/riverpod.png',
    lottieAsset: 'assets/animations/riverpod_lottie.json',
    lightTheme: _baseTheme.copyWith(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF4B39EF),
      scaffoldBackgroundColor: const Color(0xFFF5F3FF), // Violeta muy claro
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF4B39EF),
        secondary: Color(0xFF3A2CBF),
        surface: Colors.white,
        background: Color(0xFFF5F3FF),
      ),
    ),
    darkTheme: _baseTheme.copyWith(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF8B7FFF),
      scaffoldBackgroundColor: const Color(0xFF0F0C2A), // Violeta oscuro
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF8B7FFF),
        secondary: Color(0xFF6A5FFF),
        surface: Color(0xFF0F0C2A),
        background: Color(0xFF0F0C2A),
      ),
    ),
  ),

  // --- Tema Assistify ---
  AppTheme.assistify: AppThemeConfig(
    themeName: 'Assistify',
    logoAsset: 'assets/images/logos/assistify.png',
    lottieAsset: 'assets/animations/assistify_lottie.json',
    lightTheme: _baseTheme.copyWith(
      // TODO: Definir colores light para Assistify
      brightness: Brightness.light,
      primaryColor: const Color(0xFF28A8EA),
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light(primary: Color(0xFF28A8EA)),
    ),
    darkTheme: _baseTheme.copyWith(
      // TODO: Definir colores dark para Assistify
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF28A8EA),
      scaffoldBackgroundColor: _scaffoldDark,
      colorScheme: const ColorScheme.dark(primary: Color(0xFF28A8EA)),
    ),
  ),
};