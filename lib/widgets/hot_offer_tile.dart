import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../models/hot_offer.dart';

/// One row of the hot offers list: the image and the offer text share the width
/// through Expanded, as the brief asks.
class HotOfferTile extends StatelessWidget {
  const HotOfferTile({required this.offer, super.key});

  final HotOffer offer;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0E2D6)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 64,
              child: Image.asset(offer.imagePath, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 5,
            child: Text(
              offer.label(localizations),
              style: const TextStyle(fontSize: 13, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
