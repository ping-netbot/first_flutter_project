import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../models/product.dart';

/// The banner carousel at the top of the shopping screen.
class ProductCarousel extends StatefulWidget {
  const ProductCarousel({required this.products, required this.height, super.key});

  final List<Product> products;
  final double height;

  @override
  State<ProductCarousel> createState() => _ProductCarouselState();
}

class _ProductCarouselState extends State<ProductCarousel> {
  final PageController _controller = PageController(viewportFraction: 0.9);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.products.length,
        itemBuilder: (BuildContext context, int index) {
          final Product product = widget.products[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFF0E2D6)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Image.asset(product.imagePath, fit: BoxFit.contain),
              ),
            ),
          );
        },
      ),
    );
  }
}
