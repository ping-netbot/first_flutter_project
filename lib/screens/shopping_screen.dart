import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../data/catalog.dart';
import '../l10n/app_localizations.dart';
import '../models/hot_offer.dart';
import '../models/product.dart';
import '../widgets/hot_offer_tile.dart';
import '../widgets/product_card.dart';
import '../widgets/product_carousel.dart';
import '../widgets/section_label.dart';

/// The stateful shopping screen from phase 3: a responsive layout driven by
/// MediaQuery, a banner carousel, a two-column product grid, the five hot offers
/// and a cart counter in the app bar.
class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  int _cartCount = 0;

  /// Adds one item, updates the counter and confirms the action with a snack bar.
  void _addToCart() {
    setState(() {
      _cartCount++;
    });
    final AppLocalizations localizations = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(localizations.itemAddedMessage),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    // MediaQuery keeps the banner proportional on a phone and on a tablet.
    final Size screenSize = MediaQuery.sizeOf(context);
    final double carouselHeight = screenSize.height * 0.26;
    final double cardHeight = screenSize.height * 0.22;
    final int gridColumns = screenSize.width >= 600 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.appTitle),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: Row(
              children: <Widget>[
                const Icon(Icons.shopping_cart_outlined, color: AppColors.ink),
                const SizedBox(width: 4),
                Text(
                  '$_cartCount',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.ink),
                ),
              ],
            ),
          ),
        ],
      ),
      // One scroll view for the whole page, so the grid and the offers scroll together.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionLabel(text: localizations.ourProductsLabel),
            ProductCarousel(products: bannerProducts, height: carouselHeight),
            const SizedBox(height: 8),
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridColumns,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (BuildContext context, int index) {
                final Product product = products[index];
                return SizedBox(
                  height: cardHeight,
                  child: ProductCard(product: product, onAddToCart: _addToCart),
                );
              },
            ),
            SectionLabel(text: localizations.hotOffersLabel),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: hotOffers.length,
              itemBuilder: (BuildContext context, int index) {
                final HotOffer offer = hotOffers[index];
                return HotOfferTile(offer: offer);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
