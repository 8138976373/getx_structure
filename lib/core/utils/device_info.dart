import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

bool isTab(BuildContext context) {
  return (context.size!.width  > context.size!.height ) ? true : false;
}

bool isTabWithoutGet(BuildContext context) {
  return (context.size!.width  > context.size!.height ) ? true : false;
}

bool isMobile(BuildContext context) {
  return (context.size!.width < context.size!.height ) ? true : false;
}

// bool isMobile2() {
//   return (Get.context!.width < Get.context!.height) ? true : false;
// }

bool isWeb() {
  return kIsWeb ? true : false;
}

bool isIOS() {
  return !kIsWeb ?( Platform.isIOS? true:false ): false;
}

bool isWebWithFullScreen(BuildContext context) {
  return (kIsWeb && (context.size!.width  > context.size!.height )) ||
      (!kIsWeb &&
          kDebugMode &&
          Platform.isMacOS &&
          (context.size!.width  > context.size!.height ));
  // return (context.size!.width  > context.size!.height );
}

bool isWebAppBar(BuildContext context) {
  return (kIsWeb && (context.size!.width  > context.size!.height ) ||
      (!kIsWeb &&
          kDebugMode &&
          Platform.isMacOS &&
          (context.size!.width  > context.size!.height )));
  // return (context.size!.width  > context.size!.height );

  //for tab checking in web
  // return !((kIsWeb && (context.size!.width  > context.size!.height )) ||
  //        (!kIsWeb && kDebugMode && Platform.isMacOS && (context.size!.width  > context.size!.height )));

}

// bool isWebAppBar2() {
//   return kIsWeb && (Get.context!.width > Get.context!.height) ||
//       (!kIsWeb &&
//           kDebugMode &&
//           Platform.isMacOS &&
//           (Get.context!.width > Get.context!.height));
//   // return (Get.context!.width > Get.context!.height);
// }
