import 'package:material_ui/material_ui.dart';

/// The row of two images for the first project screen: one from the assets,
/// one from the internet, with a gap between them.
class FirstProjectImageRow extends StatelessWidget {
  const FirstProjectImageRow({required this.imageHeight, super.key});

  final double imageHeight;

  /// A stable public image, used to show that a network image works next to an asset.
  static const String _networkImageUrl = 'https://picsum.photos/seed/shopping/400';

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: SizedBox(
            height: imageHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/store_logo.png', fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SizedBox(
            height: imageHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              // If the device is offline the asset is shown instead, so the layout never breaks.
              child: Image.network(
                _networkImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                  return Image.asset(
                    'assets/images/product_camera.png',
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
