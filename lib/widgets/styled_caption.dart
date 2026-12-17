import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';

/// The styled caption under the two images on the first project screen:
/// a custom size, the Suwannaphum font family, a colour and bold weight.
class StyledCaption extends StatelessWidget {
  const StyledCaption({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: 'Suwannaphum',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryDark,
      ),
    );
  }
}
