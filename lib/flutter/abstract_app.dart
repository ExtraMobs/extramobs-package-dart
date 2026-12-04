import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

abstract class FlutterApp {
  void init() {}

  void run({
    Map<Object?, Object?>? zoneValues,
    ZoneSpecification? zoneSpecification,
  }) {
    runZonedGuarded(
      start,
      onZoneError,
      zoneValues: zoneValues,
      zoneSpecification: zoneSpecification,
    );
  }

  void _init() {
    WidgetsFlutterBinding.ensureInitialized();

    FlutterError.onError = onFlutterError;
    PlatformDispatcher.instance.onError = onPlatformError;
  }

  void start() {
    _init();

    init();
    runApp(body());
  }

  Widget body();

  void onZoneError(Object error, StackTrace stack) {}

  void onFlutterError(FlutterErrorDetails details) {}

  bool onPlatformError(Object error, StackTrace stack) {
    return false;
  }
}
