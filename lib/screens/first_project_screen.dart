import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/first_project_image_row.dart';
import '../widgets/styled_caption.dart';

/// The stateless screen from phase 2: an app bar, two images in a row and a
/// styled caption, everything centred with a gap between the parts.
class FirstProjectScreen extends StatelessWidget {
  const FirstProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final double imageHeight = MediaQuery.sizeOf(context).height * 0.22;

    return Scaffold(
      appBar: AppBar(title: Text(localizations.firstProjectTitle)),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                FirstProjectImageRow(imageHeight: imageHeight),
                const SizedBox(height: 28),
                StyledCaption(text: localizations.firstProjectCaption),
                const SizedBox(height: 28),
                const Icon(Icons.shopping_bag_outlined, color: AppColors.accent, size: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
