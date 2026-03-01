import 'package:logger/logger.dart';

void main() {
  const module = 'ExampleModule';
  const method = 'main';

  Logger.log(
    module: module,
    method: method,
    message: 'This is a basic log message',
    params: {'step': 1},
  );

  Logger.info(
    module: module,
    method: method,
    message: 'This is an info message',
    params: {'user': 'Alice'},
  );

  Logger.warn(
    module: module,
    method: method,
    message: 'This is a warning message',
    params: {'attempt': 3},
  );

  try {
    throw Exception('Something went wrong!');
  } catch (e, st) {
    Logger.error(
      module: module,
      method: method,
      message: 'Caught an exception',
      error: e,
      stackTrace: st,
    );
  }

  Logger.debug(
    module: module,
    method: method,
    message: 'Debugging step completed',
    params: {'step': 'debug'},
  );

  print('Logger example finished.');
}