# share_anchor

Anchor an iPad share popover to the visible bounds of a Flutter widget, including transformed buttons.

## Install from GitHub

Add this entry to your app’s dependencies in pubspec.yaml and run `flutter pub get`. Pin a reviewed commit instead of main for reproducible builds.

~~~yaml
dependencies:
  share_anchor:
    git:
      url: https://github.com/kalai7788/share_anchor.git
      ref: main
~~~

## Using it with [share_plus](https://pub.dev/packages/share_plus)

This is an independent helper. Add the plugin separately and import `package:share_anchor/share_anchor.dart`. The snippet uses app-specific callbacks and assumes the plugin is imported.

~~~dart
final origin = shareAnchor(buttonContext);
if (origin == null) return;
await SharePlus.instance.share(ShareParams(
  text: 'Take a look', sharePositionOrigin: origin,
));
~~~

Use the tapped button’s own context after layout. The rectangle is clipped to the view and does not account for overlays or ancestor clips. Test in iPad split view and after rotation.

## Tests

Run `flutter pub get` and `flutter test` in this repository. See the [test cases](test/share_anchor_test.dart) for executable examples.

[MIT license](LICENSE)
