# Logger Package

A simple and flexible logging package for Dart and Flutter applications. The `logger` package helps you easily add logging capabilities to your projects, allowing you to track application behavior, debug issues, and monitor runtime events.

## Features

- Easy-to-use Logger class with multiple log levels: log, info, warn, error, and debug.
- Customizable log output formats.
- Supports filtering logs by level.
- Lightweight and efficient.
- Compatible with both Dart and Flutter projects.

## Getting Started

To add the `logger` package to your project, include it in your `pubspec.yaml` dependencies:

```yaml
dependencies:
  logger: ^1.0.0
```

Then run:

```bash
flutter pub get
```

or for pure Dart projects:

```bash
pub get
```

## Usage Example

Here's a simple example demonstrating how to use the `Logger` class and its various logging methods:

```dart
import 'package:logger/logger.dart';

void main() {
  final logger = Logger();

  logger.log('This is a general log message.');
  logger.info('Informational message.');
  logger.warn('Warning message.');
  logger.error('Error message.');
  logger.debug('Debug message.');
}
```

## Additional Information

For more detailed information, customization options, and advanced usage, please visit the package documentation or the repository on GitHub.

If you encounter any issues or have feature requests, feel free to open an issue or contribute via pull requests.

Happy logging!
