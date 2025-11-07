// Archivo: lib/features/landing/presentation/widgets/tech_card.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:manuel_navarro/core/config/theme/app_theme.dart';

class TechCard extends ConsumerStatefulWidget {
  const TechCard({
    super.key,
    required this.theme,
    required this.title,
    required this.iconData,
    required this.bullets,
  });

  final AppTheme theme;
  final String title;
  final IconData iconData;
  final List<String> bullets;

  @override
  ConsumerState<TechCard> createState() => _TechCardState();
}

class _TechCardState extends ConsumerState<TechCard> {
  bool _isHovering = false;

  void _onHover(bool isHovering) {
    setState(() {
      _isHovering = isHovering;
    });

    final themeNotifier = ref.read(dynamicThemeProvider.notifier);
    if (isHovering) {
      themeNotifier.setHoverTheme(widget.theme);
    } else {
      themeNotifier.clearHoverTheme();
    }
  }

  void _onClick() {
    ref.read(dynamicThemeProvider.notifier).setTheme(widget.theme);
  }

  @override
  Widget build(BuildContext context) {
    // Usamos el color primario del tema actual para el borde/sombra
    final theme = Theme.of(context);
    final borderColor = theme.colorScheme.primary.withOpacity(0.5);

    // Animación de escala y sombra en hover
    final transform = _isHovering ? (Matrix4.identity()..scale(1.03)) : Matrix4.identity();
    final elevation = _isHovering ? 16.0 : 4.0;
    final shadowColor = _isHovering ? borderColor : Colors.black.withOpacity(0.1);

    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: transform,
        child: Card(
          elevation: elevation,
          shadowColor: shadowColor,
          surfaceTintColor: theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: _isHovering ? borderColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: InkWell(
            onTap: _onClick,
            borderRadius: BorderRadius.circular(16),
            hoverColor: theme.colorScheme.primary.withOpacity(0.05),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeIn(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.title,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        Icon(widget.iconData, size: 32, color: theme.colorScheme.primary),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  
                  // Lista de bullet points
                  ...widget.bullets.map((text) => FadeInUp(
                        delay: Duration(milliseconds: widget.bullets.indexOf(text) * 100 + 300),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle_outline, size: 18, color: theme.colorScheme.primary),
                              const SizedBox(width: 8),
                              Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
                            ],
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}