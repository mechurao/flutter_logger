import 'package:flutter/foundation.dart';

/// A simple logging utility for Flutter applications.
///
/// Provides different log levels: log, info, warn, error, and debug.
/// Each log includes the module name, method name, message, and optional parameters.
class Logger {
  // Private constructor to prevent instantiation
  Logger._();

  /// Logs a basic message.
  ///
  /// [module] - The name of the module where the log is coming from.
  /// [method] - The name of the method where the log is called.
  /// [message] - The message to log.
  /// [params] - Optional map of parameters to include in the log.
  static void log({
    required String module,
    required String method,
    required String message,
    Map<String, dynamic>? params,
  }) {
    final paramString = params != null ? params.toString() : '';
    debugPrint('[LOG] [$module::$method] $message $paramString');
  }

  /// Logs an informational message.
  ///
  /// [module] - The name of the module where the log is coming from.
  /// [method] - The name of the method where the log is called.
  /// [message] - The message to log.
  /// [params] - Optional map of parameters to include in the log.
  static void info({
    required String module,
    required String method,
    required String message,
    Map<String, dynamic>? params,
  }) {
    final paramString = params != null ? params.toString() : '';
    debugPrint('[INFO] [$module::$method] $message $paramString');
  }

  /// Logs a warning message.
  ///
  /// [module] - The name of the module where the log is coming from.
  /// [method] - The name of the method where the log is called.
  /// [message] - The warning message to log.
  /// [params] - Optional map of parameters to include in the log.
  static void warn({
    required String module,
    required String method,
    required String message,
    Map<String, dynamic>? params,
  }) {
    final paramString = params != null ? params.toString() : '';
    debugPrint('[WARN] [$module::$method] $message $paramString');
  }

  /// Logs an error message.
  ///
  /// [module] - The name of the module where the log is coming from.
  /// [method] - The name of the method where the log is called.
  /// [message] - The error message to log.
  /// [params] - Optional map of parameters to include in the log.
  /// [error] - Optional error object to include in the log.
  /// [stackTrace] - Optional stack trace to include in the log.
  static void error({
    required String module,
    required String method,
    required String message,
    Map<String, dynamic>? params,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    final paramString = params != null ? params.toString() : '';
    debugPrint('[ERROR] [$module::$method] $message $paramString');
    if (error != null) debugPrint('Error: $error');
    if (stackTrace != null) debugPrint(stackTrace.toString());
  }

  /// Logs a debug message.
  ///
  /// [module] - The name of the module where the log is coming from.
  /// [method] - The name of the method where the log is called.
  /// [message] - The debug message to log.
  /// [params] - Optional map of parameters to include in the log.
  static void debug({
    required String module,
    required String method,
    required String message,
    Map<String, dynamic>? params,
  }) {
    final paramString = params != null ? params.toString() : '';
    debugPrint('[DEBUG] [$module::$method] $message $paramString');
  }
}