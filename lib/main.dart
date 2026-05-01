import 'package:flutter/material.dart';

import 'package:stx_animations/app/index.dart';
import 'package:stx_animations/localization/index.dart';

void main() async {
  await initializeApp();

  runApp(
    EasyLocalization(
      path: CodegenLoader.path,
      supportedLocales: CodegenLoader.supportedLocales,
      fallbackLocale: CodegenLoader.supportedLocales.last,
      assetLoader: const CodegenLoader(),
      child: StxAnimations(),
    ),
  );
}
