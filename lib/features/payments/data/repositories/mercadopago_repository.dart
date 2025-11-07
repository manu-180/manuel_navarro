// Archivo: lib/features/payments/data/repositories/mercadopago_repository.dart (CORREGIDO)
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:manuel_navarro/core/providers/supabase_providers.dart';
import 'package:manuel_navarro/features/services/domain/models/plan_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:manuel_navarro/main.dart'; // Importamos el provider de URL

part 'mercadopago_repository.g.dart';

class MercadoPagoRepository {
  MercadoPagoRepository(this._supabase, this._supabaseUrl);

  final SupabaseClient _supabase;
  final String _supabaseUrl;
  
  // URL de la Edge Function
  String get _edgeFunctionUrl => '$_supabaseUrl/functions/v1/create-preference-mp';

  /// Llama a la Edge Function para crear la preferencia de pago en Mercado Pago.
  /// Luego, lanza la URL de checkout.
  Future<void> createPreferenceAndLaunchCheckout({
    required ServicePlan plan,
    required String userEmail,
    required String userId,
  }) async {
    final session = _supabase.auth.currentSession;
    if (session == null) {
      throw Exception('Usuario no autenticado. El login es requerido.');
    }
    final jwt = session.access_token;

    try {
      if (kDebugMode) {
        print('Llamando a Edge Function: $_edgeFunctionUrl');
      }
      
      final response = await _supabase.functions.invoke(
        'create-preference-mp', 
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $jwt',
        },
        body: jsonEncode({
          'plan': {
            'id': plan.id,
            'name': plan.name,
            'price': plan.price,
            'description': plan.description,
          },
          'userEmail': userEmail,
          'userId': userId,
        }),
      );

      final responseData = response.data;
      final String? checkoutUrl = responseData['checkoutUrl'];
      
      if (checkoutUrl == null || checkoutUrl.isEmpty) {
        throw Exception('La Edge Function no devolvió una URL de checkout válida.');
      }

      final uri = Uri.parse(checkoutUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.inAppWebView,
        );
      } else {
        throw Exception('No se pudo abrir la URL de pago: $checkoutUrl');
      }

    } on FunctionsException catch (e) {
      throw Exception('Error en el servicio de pago: ${e.message}');
    } catch (e) {
      throw Exception('Error desconocido al iniciar el pago: $e');
    }
  }
}

@riverpod
MercadoPagoRepository mercadoPagoRepository(MercadoPagoRepositoryRef ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  // Obtenemos la URL del provider inyectado en main.dart
  final supabaseUrl = ref.watch(supabaseUrlProvider); 
  
  return MercadoPagoRepository(supabaseClient, supabaseUrl);
}