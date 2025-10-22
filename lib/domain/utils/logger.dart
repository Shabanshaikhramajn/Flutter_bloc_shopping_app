import 'package:flutter/foundation.dart';
import 'package:logger/web.dart';

final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 2,
    errorMethodCount: 8,
    lineLength: 100,
    colors: true,
    printEmojis: false,
    
  ),
  level: kReleaseMode ? Level.nothing : Level.debug
);
