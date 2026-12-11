import 'dart:async';

import 'package:utils_well_dart/src/tools/result.dart';

Future<Result<T, (Object e, StackTrace s)>> tryFor<T>(
  int times,
  FutureOr<T> Function() action, {
  Duration waitDuration = const Duration(seconds: 1),
  FutureOr<bool> Function(Object e, StackTrace stk)? shouldRetry,
}) async {
  for (var i = 0; i < times; i++) {
    try {
      return Success(await action());
    } catch (e, stk) {
      if (i < times - 1) {
        if (await shouldRetry?.call(e, stk) == false) return Failure((e, stk));
        await Future.delayed(waitDuration);
        continue;
      }
      return Failure((e, stk));
    }
  }
  throw Exception('Failed after $times attempts');
}
