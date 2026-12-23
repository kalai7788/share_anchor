import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:share_anchor/share_anchor.dart';

void main() {
  testWidgets('clips the anchor to the screen', (tester) async {
    final key = GlobalKey();
    await tester.pumpWidget(Align(
      alignment: Alignment.topLeft,
      child: Transform.translate(offset: const Offset(-10, 0),
        child: SizedBox(key: key, width: 40, height: 30)),
    ));
    final context = key.currentContext!;
    expect(shareAnchor(context), const Rect.fromLTWH(0, 0, 30, 30));
    await tester.pumpWidget(const SizedBox());
    expect(shareAnchor(context), isNull);
  });
}
