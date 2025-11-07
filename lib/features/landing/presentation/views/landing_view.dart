// Archivo: lib/features/landing/presentation/views/landing_view.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:manuel_navarro/core/config/theme/app_theme.dart';
import 'package:manuel_navarro/core/config/theme/app_theme_providers.dart';
import 'package:manuel_navarro/features/landing/presentation/widgets/tech_card.dart';
import 'package:responsive_builder/responsive_builder.dart';

class LandingView extends ConsumerWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    // --- Obtenemos la configuración del tema actual ---
    final themeConfig = ref.watch(currentAppThemeConfigProvider);

    // --- Nota: Se eliminó el Scaffold y el AppBar ---
    // MainLayout ahora proporciona el Scaffold.
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- Animación Lottie Dinámica ---
              SizedBox(
                height: 150,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: themeConfig.lottieAsset != null
                      ? Lottie.asset(
                          themeConfig.lottieAsset!,
                          key: ValueKey(themeConfig.lottieAsset),
                          height: 150,
                          // No mostramos Lottie si el tema es Neutral
                          frameRate: FrameRate(60),
                        )
                      : const SizedBox(
                          height: 150), // Espacio reservado
                ),
              ),
              const SizedBox(height: 24),
              // --- Fin de Lottie ---

              FadeInDown(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  'Desarrollador Full-Stack & Mobile',
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: Text(
                  'Especializado en crear experiencias de usuario fluidas y eficientes\ncon Flutter, Supabase y Riverpod.',
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 60),

              // --- Sección de Cards de Tecnología ---
              ResponsiveBuilder(
                builder: (context, sizingInfo) {
                  final bool isMobile =
                      sizingInfo.isMobile || sizingInfo.isTablet;
                  if (isMobile) {
                    // Layout en Columna para pantallas pequeñas
                    return const Column(
                      children: [
                        _FlutterCard(),
                        SizedBox(height: 24),
                        _SupabaseCard(),
                        SizedBox(height: 24),
                        _RiverpodCard(),
                        SizedBox(height: 24),
                        _AssistifyCard(),
                      ],
                    );
                  }

                  // Layout en Fila (dividido) para pantallas anchas
                  return const Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _FlutterCard()),
                          SizedBox(width: 24),
                          Expanded(child: _SupabaseCard()),
                          SizedBox(width: 24),
                          Expanded(child: _RiverpodCard()),
                        ],
                      ),
                      SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(flex: 2, child: _AssistifyCard()),
                          Expanded(flex: 1, child: SizedBox()), // Spacer
                        ],
                      )
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Widgets privados para las Cards ---

class _FlutterCard extends StatelessWidget {
  const _FlutterCard();

  @override
  Widget build(BuildContext context) {
    return const TechCard(
      theme: AppTheme.flutter,
      title: 'Flutter',
      iconData: FontAwesomeIcons.bolt,
      bullets: [
        'UI nativa compilada para Móvil, Web y Escritorio desde una única base de código.',
        'Rendimiento excepcional y control total sobre cada píxel.',
        'Hot Reload para iteraciones de desarrollo ultra-rápidas.',
      ],
    );
  }
}

class _SupabaseCard extends StatelessWidget {
  const _SupabaseCard();

  @override
  Widget build(BuildContext context) {
    return const TechCard(
      theme: AppTheme.supabase,
      title: 'Supabase',
      iconData: FontAwesomeIcons.database,
      bullets: [
        'Backend "Open Source" sobre Postgres.',
        'Autenticación, Base de Datos en tiempo real y Storage en minutos.',
        'Row Level Security (RLS) para control de acceso granular.',
      ],
    );
  }
}

class _RiverpodCard extends StatelessWidget {
  const _RiverpodCard();

  @override
  Widget build(BuildContext context) {
    return const TechCard(
      theme: AppTheme.riverpod,
      title: 'Riverpod',
      iconData: FontAwesomeIcons.water,
      bullets: [
        'Gestión de estado robusta, segura y compilada.',
        'Independiente del árbol de widgets y fácil de testear.',
        'Manejo simple de estados asíncronos (loading, error, data).',
      ],
    );
  }
}

class _AssistifyCard extends StatelessWidget {
  const _AssistifyCard();

  @override
  Widget build(BuildContext context) {
    return const TechCard(
      theme: AppTheme.assistify,
      title: 'Mi Proyecto: Assistify',
      iconData: FontAwesomeIcons.robot,
      bullets: [
        'Mi aplicación SaaS de asistencia virtual inteligente.',
        'Demostración de integración compleja de APIs y servicios.',
        '¿Quieres una app mobile? Explora este tema.',
      ],
    );
  }
}