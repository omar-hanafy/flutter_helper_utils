<table style="border:none;">
  <tr style="border:none;">
    <td style="vertical-align:top; border:none; min-width:400px;">
      <h1 style="border:none;">Flutter Helper Utils</h1>
      <p>
        <code>flutter_helper_utils</code> is a curated Flutter utility package
        focused on a few high-value areas:
      </p>
      <ul>
        <li>adaptive UI and breakpoint helpers</li>
        <li>color parsing, transformation, and accessibility utilities</li>
        <li>typed list and sliver list widgets</li>
        <li>focused <code>BuildContext</code> and UI extensions</li>
        <li>
          <code>dart_helper_utils</code> re-exported for the Dart-only helpers
          that still fit the package surface
        </li>
      </ul>
    </td>
    <td style="vertical-align:top; border:none;">
      <a href="https://pub.dev/packages/flutter_helper_utils" target="_blank">
        <img
          src="https://raw.githubusercontent.com/omar-hanafy/flutter_helper_utils/main/dash-tools.png"
          alt="Flutter Helper Utils Logo"
          style="max-width:220px;"
        />
      </a>
    </td>
  </tr>
</table>

Requires Flutter 3.47.7+ and Dart 3.13.5+. Version 11 re-exports
`dart_helper_utils` 7.x from the main library and uses the standalone
`material_ui` library for Material-specific helpers.

## Documentation

Full documentation: **<https://omar-hanafy.github.io/flutter_helper_utils/>**

The site is built from `site/` in this repository, so it ships with the
package rather than trailing behind it.

## AI coding-assistant support

This repository ships a package-specific **agent plugin** for
**Claude Code** and **OpenAI Codex** (this is tooling for coding agents,
not a runtime feature of the Flutter package). It teaches the agent the
exact flutter_helper_utils APIs - breakpoint/adaptive-UI semantics,
TypedListView contracts, color parsing and WCAG helpers, navigation and
theme member names, and the migration steps from v8 through v11.

Install in **Claude Code**:

```
/plugin marketplace add omar-hanafy/flutter_helper_utils
/plugin install flutter-helper-utils@flutter-helper-utils-tools
```

Install in **OpenAI Codex** (CLI; the IDE extension does not support
plugins - use its `$skill-installer` there instead):

```
codex plugin marketplace add omar-hanafy/flutter_helper_utils
codex plugin add flutter-helper-utils@flutter-helper-utils-tools
```

Start a new agent session after installing so the skills load. Then try
prompts like "make this screen adaptive with flutter_helper_utils
breakpoints" or "migrate this app from flutter_helper_utils 8.x to 9.x",
or invoke a skill explicitly in Claude Code, e.g.
`/flutter-helper-utils:use-flutter-helper-utils`.

The plugin is installed from this Git repository (not from the pub.dev
archive), contains markdown skills only - no hooks, no MCP servers, no
telemetry - and its version tracks the package version. Details, the full
capability list, updating, and uninstalling are in
[tooling/ai/flutter-helper-utils/README.md](https://github.com/omar-hanafy/flutter_helper_utils/blob/main/tooling/ai/flutter-helper-utils/README.md).

## Install

```yaml
dependencies:
  flutter_helper_utils: ^11.0.0
```

## Imports

Most users should import the package once:

```dart
import 'package:flutter_helper_utils/flutter_helper_utils.dart';
```

If you only want the shortcut-heavy surface, use the opt-in sugar import:

```dart
import 'package:flutter_helper_utils/sugar.dart';
```

For Material widgets and helpers, also depend on `material_ui: ^1.6.0` and import
`package:material_ui/material_ui.dart`. FHU does not export Material types.
Use a `material_ui.MaterialApp` with matching themes and Scaffold widgets.
SDK Material theme, scaffold, snackbar, and carousel types are distinct; see
[the v10 migration guide](migration_guides.md#version-1000).

## Notifiers

Notifier utilities were extracted from this package in v9.

If you need the old notifier-style workflows, use [`better_value_notifier`](https://pub.dev/packages/better_value_notifier)

## Highlights

### Adaptive UI

```dart
runApp(
  const PlatformTypeProvider(
    child: MyApp(),
  ),
);

@override
Widget build(BuildContext context) {
  final breakpoint = context.watchBreakpoint;

  if (breakpoint.isMobile) {
    return const MobileLayout();
  }
  if (breakpoint.isTablet) {
    return const TabletLayout();
  }
  return const DesktopLayout();
}
```

### PlatformEnv

```dart
final report = PlatformEnv.report();
final os = PlatformEnv.operatingSystem;
final locale = PlatformEnv.localeName;
final processors = PlatformEnv.numberOfProcessors;
```

### Color Toolkit

```dart
final brand = tryToColor('#F97316') ?? Colors.orange;
final accent = tryToColor('rgb(14 165 233)') ?? Colors.blue;

final hex = brand.toHex(includeAlpha: true);
final readableText = brand.contrastColor();
final passesAA = brand.meetsWCAG(
  readableText,
  level: WCAGLevel.aa,
  context: WCAGContext.normalText,
);
```

Color parsing supports:

- hex strings
- `rgb(...)` and `rgba(...)`
- `hsl(...)` and `hsla(...)`
- `hwb(...)`
- CSS named colors

### Typed Lists

```dart
TypedListView<Product>(
  items: products,
  itemBuilder: (context, index, product) {
    return ProductTile(product: product);
  },
  spacing: 12,
  header: const Text('Products'),
);
```

```dart
CustomScrollView(
  slivers: [
    const SliverAppBar(title: Text('Products')),
    products.buildSliverList(
      itemBuilder: (context, index, product) {
        return ProductTile(product: product);
      },
      spacing: 12,
    ),
  ],
);
```

### BuildContext and UI Helpers

Use `context.popPage()` for guarded back navigation and
`context.forcePopPage()` when the current route should be removed directly.

```dart
context.pushPage(const DetailsPage());
await context.popPage();
context.showSnackBar(const SnackBar(content: Text('Saved')));
context.unfocus();

final theme = context.themeData;
final width = context.widthPx;
final height = context.heightPx;
```

### Opt-in Sugar

```dart
final padding = 16.edgeInsetsAll;
final hSpace = 12.heightBox();
final radius = 24.allCircular;
final rawColor = 0xFFF97316.color;
```

`0xFFF97316.color` lives in `sugar.dart`, not in the main color toolkit.

## Widgets

Included widgets and widget systems:

- `PlatformTypeProvider`
- `PlatformInfoLayoutBuilder`
- `BreakpointLayoutBuilder`
- `TypedListView`
- `TypedSliverList`
- `GradientWidget`
- `MultiTapDetector`
- `ThemeWithoutEffects`

## Migration

Upgrading from 10.x changes the Dart helpers reached through the main import.
Integer statistics return fractional results, calendar operations preserve UTC
and local calendar days, and some string helpers change their output. The
[v11 migration guide](migration_guides.md#version-1100) covers the optional
`migrate_from_10.dart` import for bulk renames and the changes to review by hand.

## Example

The example app in `example/` demonstrates the current package surface with
`material_ui`, including theme, navigation, colors, adaptive UI, and typed lists.

## License

MIT
