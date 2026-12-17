import '../l10n/app_localizations.dart';

/// The products the shop sells. The id keeps the model independent of the display language.
enum ProductId { headphones, watch, shoe, bag, camera, lamp }

/// One product card: an id for the label and the image shown in the card.
class Product {
  const Product({required this.id, required this.imagePath});

  final ProductId id;
  final String imagePath;

  /// The localised name of the product, read from the ARB files.
  String label(AppLocalizations localizations) {
    switch (id) {
      case ProductId.headphones:
        return localizations.productHeadphones;
      case ProductId.watch:
        return localizations.productWatch;
      case ProductId.shoe:
        return localizations.productShoe;
      case ProductId.bag:
        return localizations.productBag;
      case ProductId.camera:
        return localizations.productCamera;
      case ProductId.lamp:
        return localizations.productLamp;
    }
  }
}
