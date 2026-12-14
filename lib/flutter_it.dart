/// Convenience package that re-exports the entire flutter_it ecosystem for
/// DartNative:
/// - **get_it**: Service locator and dependency injection
/// - **watch_it**: Reactive state management built on get_it
/// - **command_it**: Command pattern with automatic loading/error states
/// - **command_it_dartnative**: `CommandBuilder` widget and `CommandResult.toWidget()`
/// - **listen_it**: `ValueListenable` operators and reactive collections
///
/// Learn more at https://flutter-it.dev
library;

export 'package:command_it/command_it.dart';
export 'package:command_it_dartnative/command_it_dartnative.dart';
export 'package:get_it/get_it.dart';
export 'package:listen_it/listen_it.dart';
export 'package:watch_it/watch_it.dart';
