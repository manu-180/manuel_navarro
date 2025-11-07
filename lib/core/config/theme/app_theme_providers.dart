// Archivo: lib/core/config/theme/app_theme_providers.dart
import 'package.riverpod_annotation/riverpod_annotation.dart';
import 'package:manuel_navarro/core/config/theme/app_theme.dart';
import 'package:manuel_navarro/core/config/theme/app_theme_config.dart';

part 'app_theme_providers.g.dart';

/// Un provider simple que devuelve el objeto de configuración [AppThemeConfig]
/// basado en un [AppTheme] enum.
@riverpod
AppThemeConfig appThemeConfig(AppThemeConfigRef ref, AppTheme theme) {
  return appThemeConfigMap[theme]!;
}

/// Este provider clave observa el estado del tema dinámico (incluyendo hovers)
/// y devuelve el [AppThemeConfig] completo para el tema actualmente activo.
///
/// La UI debe escuchar a ESTE provider para obtener los colores, assets, etc.
@riverpod
AppThemeConfig currentAppThemeConfig(CurrentAppThemeConfigRef ref) {
  // 1. Observa el 'dynamicThemeProvider' para saber cuál es el tema actual
  //    (ya sea 'hover' o 'persistente').
  final currentThemeEnum = ref.watch(dynamicThemeProvider.select(
    (themeNotifier) => themeNotifier.currentTheme,
  ));

  // 2. Usando el enum actual, obtiene los datos de configuración correspondientes.
  return ref.watch(appThemeConfigProvider(currentThemeEnum));
}