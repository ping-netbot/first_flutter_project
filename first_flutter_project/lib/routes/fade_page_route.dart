import 'package:material_ui/material_ui.dart';

/// A page route that fades the new screen in while the old one fades out.
///
/// This is the transition the sign up form uses to hand over to the shopping
/// screen, which is the animation the brief asks for in phase 5.
class FadePageRoute<T> extends PageRouteBuilder<T> {
  FadePageRoute({required this.builder})
      : super(
          transitionDuration: const Duration(milliseconds: 450),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) =>
              builder(context),
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) {
            // Ease in and out so the fade does not feel mechanical at either end.
            final Animation<double> fade = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            );
            return FadeTransition(opacity: fade, child: child);
          },
        );

  /// Builds the screen the route shows.
  final WidgetBuilder builder;
}
