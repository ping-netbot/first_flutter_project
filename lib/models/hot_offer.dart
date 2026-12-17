import '../l10n/app_localizations.dart';

/// The five hot offers listed under the product grid.
enum OfferId { headphones, watch, delivery, bundle, camera }

/// One row of the hot offers list.
class HotOffer {
  const HotOffer({required this.id, required this.imagePath});

  final OfferId id;
  final String imagePath;

  /// The localised offer text, read from the ARB files.
  String label(AppLocalizations localizations) {
    switch (id) {
      case OfferId.headphones:
        return localizations.offerHeadphones;
      case OfferId.watch:
        return localizations.offerWatch;
      case OfferId.delivery:
        return localizations.offerDelivery;
      case OfferId.bundle:
        return localizations.offerBundle;
      case OfferId.camera:
        return localizations.offerCamera;
    }
  }
}
