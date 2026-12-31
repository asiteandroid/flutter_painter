import 'package:flutter/painting.dart';

/// Custom BoxShadow that can be passed its [BlurStyle].
///
/// This is used to show an outer shadow blur for object controls.
class BorderBoxShadow extends BoxShadow {
  /// Creates a new [BorderBoxShadow] with the given `blurStyle` and other arguments matching [BoxShadow].
  const BorderBoxShadow({
    super.color,
    super.offset,
    super.blurRadius,
    super.spreadRadius,
    super.blurStyle = BlurStyle.outer,
  });

  /// Asite: paints the shadow as a stroke so only the border casts it. With the default fill the
  /// shadow covered the whole control box on iOS (Flutter 3.19 and later).
  @override
  Paint toPaint() {
    final Paint result = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..maskFilter = MaskFilter.blur(blurStyle, blurSigma);
    assert(() {
      if (debugDisableShadows) result.maskFilter = null;
      return true;
    }());
    return result;
  }
}
