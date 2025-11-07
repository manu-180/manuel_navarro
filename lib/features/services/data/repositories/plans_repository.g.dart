// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plans_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider para el repositorio de planes

@ProviderFor(plansRepository)
const plansRepositoryProvider = PlansRepositoryProvider._();

/// Provider para el repositorio de planes

final class PlansRepositoryProvider extends $FunctionalProvider<PlansRepository,
    PlansRepository, PlansRepository> with $Provider<PlansRepository> {
  /// Provider para el repositorio de planes
  const PlansRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'plansRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$plansRepositoryHash();

  @$internal
  @override
  $ProviderElement<PlansRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlansRepository create(Ref ref) {
    return plansRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlansRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlansRepository>(value),
    );
  }
}

String _$plansRepositoryHash() => r'f154e072a4aa818ac08f3c433e167f7a240d0fd9';
