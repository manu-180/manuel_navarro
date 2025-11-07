// Archivo: lib/features/services/presentation/widgets/plan_card.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:manuel_navarro/features/auth/presentation/providers/auth_providers.dart';
import 'package:manuel_navarro/features/payments/data/repositories/mercadopago_repository.dart';
import 'package:manuel_navarro/features/services/domain/models/plan_model.dart';

class PlanCard extends ConsumerStatefulWidget {
  const PlanCard({
    super.key,
    required this.plan,
  });

  final ServicePlan plan;

  @override
  ConsumerState<PlanCard> createState() => _PlanCardState();
}

class _PlanCardState extends ConsumerState<PlanCard> {
  bool _isHovering = false;
  bool _isLoading = false;

  void _onHover(bool isHovering) {
    setState(() {
      _isHovering = isHovering;
    });
  }

  // --- Lógica de Compra ---
  void _onBuyPressed(BuildContext context) async {
    final user = ref.read(currentUserProvider);

    if (user == null || user.email == null) {
      // Caso 1: Usuario no logueado
      _showAuthRequiredDialog(context);
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref.read(mercadoPagoRepositoryProvider).createPreferenceAndLaunchCheckout(
        plan: widget.plan,
        userEmail: user.email!,
        userId: user.id,
      );
      
      // La compra exitosa será manejada por las URL de redirección de MP.
      // Aquí simplemente mostramos un mensaje temporal.
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Redirigiendo a Mercado Pago...')),
        );
      }
      
    } catch (e) {
      // Caso 3: Manejo de errores de la Edge Function o red
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceFirst('Exception: ', '')),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // --- Diálogo para usuario no logueado ---
  void _showAuthRequiredDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Autenticación Requerida'),
        content: const Text('Debes iniciar sesión con Google para proceder con la compra y asociar el servicio a tu cuenta.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton.icon(
            icon: const Icon(FontAwesomeIcons.google, size: 16),
            label: const Text('Iniciar Sesión'),
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(authRepositoryProvider).signInWithGoogle();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final borderColor = colorScheme.primary.withOpacity(0.5);

    final currencyFormatter = NumberFormat.currency(
      locale: 'es_AR',
      symbol: '\$',
      decimalDigits: 0,
    );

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
          surfaceTintColor: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: _isHovering ? borderColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- Nombre del Plan ---
                FadeIn(
                  child: Text(
                    widget.plan.name,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // --- Descripción Corta (para planes de video) ---
                if (widget.plan.type == PlanType.video)
                  FadeIn(
                    child: Text(
                      widget.plan.description,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                const SizedBox(height: 16),

                // --- Precio ---
                FadeIn(
                  delay: const Duration(milliseconds: 100),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      currencyFormatter.format(widget.plan.price),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // --- Lista de Features ---
                ...widget.plan.features.map((text) => FadeInUp(
                      delay: Duration(milliseconds: widget.plan.features.indexOf(text) * 100 + 300),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check, size: 18, color: colorScheme.primary),
                            const SizedBox(width: 10),
                            Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
                          ],
                        ),
                      ),
                    )),
                
                const Spacer(),
                const SizedBox(height: 24),

                // --- Botón de Comprar Dinámico ---
                FadeInUp(
                  delay: const Duration(milliseconds: 800),
                  child: FilledButton(
                    onPressed: _isLoading ? null : () => _onBuyPressed(context),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      textStyle: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: _isLoading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: colorScheme.onPrimary,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text('Contratar Ahora'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}