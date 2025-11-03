// lib/core/bindings/binding_helper.dart
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

getPlatformBinding(Bindings web, Bindings mobile) => kIsWeb ? web : mobile;
