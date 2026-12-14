# flutter_it (DartNative)

A convenience umbrella package that re-exports the entire **flutter_it** ecosystem for **DartNative** in one import, keeping your `pubspec.yaml` and `import 'package:flutter_it/flutter_it.dart';` identical to Flutter.

> **Requirement:** **DartNative 1.13.0 or later** (`dn upgrade`), required by `watch_it` (`dnBuildingElement` and `Element.addUnmountCallback`).

## Installation

```bash
dn pub add flutter_it
```

Or in `pubspec.yaml`:

```yaml
dependencies:
  flutter_it: ^3.0.0
```

Then import once:

```dart
import 'package:flutter_it/flutter_it.dart';
```

## What's Included

- **`get_it`** (`^9.3.0`, from pub.dev) - Service locator and dependency injection
- **`watch_it`** (`^2.6.0`, from dartpub.dev) - Reactive state management built on `get_it` (works in any `StatelessWidget`, `StatefulWidget`, or `Builder`, plus source-compatible `WatchingWidget` / `WatchItMixin`)
- **`command_it`** (`^10.0.0`, from dartpub.dev) - Command pattern with automatic loading/error/progress state
- **`command_it_flutter`** (`^1.0.0`, from dartpub.dev) - `CommandBuilder` widget and `CommandResult.toWidget()`
- **`listen_it`** (`^7.0.0`, from dartpub.dev) - `ValueListenable` operators and reactive collections (`ListNotifier`, `MapNotifier`, `SetNotifier`)

For complete documentation, see [flutter-it.dev](https://flutter-it.dev).
