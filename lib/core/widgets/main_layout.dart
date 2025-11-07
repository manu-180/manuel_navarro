// Archivo: lib/core/widgets/main_layout.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:manuel_navarro/core/config/theme/app_theme.dart';
import 'package:manuel_navarro/core/config/theme/app_theme_providers.dart';
import 'package:manuel_navarro/core/config/theme/brightness_provider.dart';
// Importamos los providers de auth
import 'package:manuel_navarro/features/auth/presentation/providers/auth_providers.dart';
import 'package:url_launcher/url_launcher.dart';

class MainLayout extends ConsumerWidget {
  const MainLayout({
    required this.child,
    super.key,
  });

  /// El widget de la página actual que GoRouter inyecta aquí.
  final Widget child;

  void _launchWhatsApp(BuildContext context) async {
    final Uri whatsappUri = Uri.parse('https://wa.me/5491134272488');
    if (!await launchUrl(whatsappUri)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir WhatsApp.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final brightness = ref.watch(brightnessModeProvider);
    final isDark = brightness == ThemeMode.dark;
    final themeConfig = ref.watch(currentAppThemeConfigProvider);

    // --- Escuchamos el estado de autenticación ---
    final authState = ref.watch(authStateStreamProvider);

    return Scaffold(
      // --- AppBar persistente ---
      appBar: AppBar(
        title: themeConfig.logoAsset != null
            ? AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Image.asset(
                  themeConfig.logoAsset!,
                  key: ValueKey(themeConfig.logoAsset),
                  height: 32,
                  color: (themeConfig.themeName == 'Supabase' && isDark)
                      ? Colors.white
                      : null,
                ),
              )
            : GestureDetector(
                onTap: () => context.goNamed('home'), // Volver a home
                child: Text(
                  'Manuel Navarro',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
        actions: [
          // TODO: Mover esto a un 'Drawer' o 'PopupMenu' en móvil
          TextButton(
            onPressed: () => context.goNamed('home'),
            child: const Text('Home'),
          ),
          TextButton(
            onPressed: () => context.goNamed('services'),
            child: const Text('Servicios'),
          ),
          TextButton(
            onPressed: () => context.goNamed('about'),
            child: const Text('Sobre Mí'),
          ),
          TextButton(
            onPressed: () => context.goNamed('contact'),
            child: const Text('Contacto'),
          ),
          const SizedBox(width: 24),

          // --- Toggle Modo Claro/Oscuro ---
          IconButton(
            onPressed: () {
              ref.read(brightnessModeProvider.notifier).toggleMode();
            },
            icon: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
          ),

          // --- Botón Reset Tema (Neutral) ---
          IconButton(
            tooltip: 'Resetear Tema',
            onPressed: () {
              ref.read(dynamicThemeProvider.notifier).setTheme(AppTheme.neutral);
            },
            icon: const Icon(Icons.palette_outlined),
          ),
          const SizedBox(width: 16),

          // --- Botón Dinámico de Auth ---
          // 
          authState.when(
            // Estado de carga (esperando el stream)
            loading: () => const Padding(
              padding: EdgeInsets.all(8.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            // Estado de error
            error: (error, stack) => Tooltip(
              message: 'Error de autenticación',
              child: IconButton(
                icon: const Icon(Icons.error_outline, color: Colors.red),
                onPressed: () {
                  // Opcional: mostrar error
                },
              ),
            ),
            // Estado con datos (logueado o no logueado)
            data: (user) {
              if (user == null) {
                // --- NO Logueado: Mostrar Botón de Login ---
                return FilledButton.icon(
                  onPressed: () {
                    ref.read(authRepositoryProvider).signInWithGoogle();
                  },
                  icon: const Icon(FontAwesomeIcons.google, size: 16),
                  label: const Text('Login'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              } else {
                // --- SÍ Logueado: Mostrar Avatar y Menú de Logout ---
                return PopupMenuButton<String>(
                  tooltip: 'Mi Cuenta',
                  onSelected: (value) {
                    if (value == 'logout') {
                      ref.read(authRepositoryProvider).signOut();
                    }
                  },
                  itemBuilder: (BuildContext context) => [
                    const PopupMenuItem(
                      enabled: false,
                      child: Text('Mi Perfil'), // TODO: Ir a perfil
                    ),
                    const PopupMenuDivider(),
                    const PopupMenuItem(
                      value: 'logout',
                      child: Row(
                        children: [
                          Icon(Icons.logout, size: 20),
                          SizedBox(width: 8),
                          Text('Cerrar Sesión'),
                        ],
                      ),
                    ),
                  ],
                  child: CircleAvatar(
                    radius: 18,
                    backgroundImage: (user.userMetadata?['avatar_url'] != null)
                        ? NetworkImage(user.userMetadata!['avatar_url'])
                        : null,
                    child: (user.userMetadata?['avatar_url'] == null)
                        ? const Icon(Icons.person_outline, size: 20)
                        : null,
                  ),
                );
              }
            },
          ),
          const SizedBox(width: 20),
        ],
      ),

      // --- Botón Flotante de WhatsApp ---
      floatingActionButton: FloatingActionButton(
        onPressed: () => _launchWhatsApp(context),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        tooltip: 'Contáctame por WhatsApp',
        child: const Icon(FontAwesomeIcons.whatsapp),
      ),

      // --- Aquí se renderiza la página actual ---
      body: child,
    );
  }
}
