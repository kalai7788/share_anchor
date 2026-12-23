import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Global logical bounds clipped to the Flutter view. Call after layout.
/// Returns null when the widget is unavailable or outside the view.
Rect? shareAnchor(BuildContext context) {
  if (!context.mounted) return null;
  final box = context.findRenderObject();
  if (box is! RenderBox || !box.attached || !box.hasSize) return null;
  final view = View.of(context);
  final screen = Offset.zero & (view.physicalSize / view.devicePixelRatio);
  final bounds = MatrixUtils.transformRect(
    box.getTransformTo(null), Offset.zero & box.size,
  );
  if (!bounds.isFinite) return null;
  final visible = bounds.intersect(screen);
  return visible.isEmpty ? null : visible;
}
