import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';

void main() {
  final originalDebugPrint = debugPrint;

  setUp(() {
    debugPrint = (String? message, {int? wrapWidth}) {
      print(message);
    };
  });

  tearDown(() {
    debugPrint = originalDebugPrint;
  });

  test('Logger.log prints message', () {
    Logger.log(
      module: 'TestModule',
      method: 'logTest',
      message: 'This is a log message',
      params: {'key': 'value'},
    );
  });

  test('Logger.info prints message', () {
    Logger.info(
      module: 'TestModule',
      method: 'infoTest',
      message: 'This is an info message',
      params: {'key': 'value'},
    );
  });

  test('Logger.warn prints message', () {
    Logger.warn(
      module: 'TestModule',
      method: 'warnTest',
      message: 'This is a warning message',
    );
  });

  test('Logger.error prints message with error and stackTrace', () {
    Logger.error(
      module: 'TestModule',
      method: 'errorTest',
      message: 'This is an error message',
      error: 'SomeError',
      stackTrace: null,
    );
  });

  test('Logger.debug prints debug message', () {
    Logger.debug(
      module: 'TestModule',
      method: 'debugTest',
      message: 'This is a debug message',
    );
  });
}