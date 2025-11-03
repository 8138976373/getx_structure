import 'package:flutter/foundation.dart';

void commonPrint(message) {
  if (kDebugMode) {
    // log(message.toString());
    print(message);
  }
}