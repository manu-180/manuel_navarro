// Archivo: lib/core/config/theme/app_theme.dart
import 'package.riverpod_annotation/riverpod_annotation.dart';

part 'app_theme.g.dart';

/// Define los posibles temas principales de la aplicación.
enum AppTheme {
  neutral,
  flutter,
  supabase,
  riverpod,
  assistify,
}

/// Gestiona el estado del tema dinámico de la aplicación.
///
/// Este provider maneja la lógica de 'hover' (tema temporal)
/// y 'click' (tema persistente).
@riverpod
class DynamicTheme extends _$DynamicTheme {
  AppTheme? _hoverTheme;

  @override
  AppTheme build() {
    // TODO: Cargar el último tema persistente desde SharedPreferences
    return AppTheme.neutral; // Estado inicial por defecto
  }

  /// El tema que se debe mostrar en la UI.
  /// Da prioridad al tema 'hover' si existe, si no, usa el estado persistente.
  AppTheme get currentTheme => _hoverTheme ?? state;

  /// Se llama al hacer 'onHover' en una card de tecnología.
  void setHoverTheme(AppTheme? theme) {
    if (theme == _hoverTheme) return; // Sin cambios
    _hoverTheme = theme;
    // Notifica a los oyentes que 'currentTheme' ha cambiado
    ref.notifyListeners();
  }

  /// Se llama al hacer 'onClick' en una card de tecnología.
  /// Establece el tema de forma persistente.
  void setTheme(AppTheme theme) {
    _hoverTheme = null; // Limpia el hover al hacer click
    state = theme;
    // TODO: Guardar 'state' en SharedPreferences
  }

  /// Limpia el tema 'hover' (ej. al salir el mouse de la card).
  void clearHoverTheme() {
    if (_hoverTheme == null) return; // Sin cambios
    _hoverTheme = null;
    ref.notifyListeners();
  }
}