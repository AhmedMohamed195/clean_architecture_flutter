import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talaby_dashboard/app.dart';

import 'app_injector.dart';
import 'bloc_observer.dart';
import 'core/helpers/l10n.dart';
import 'core/helpers/system_ui_helper.dart';

// import 'package:flutter/foundation.dart';
// import 'package:device_preview/device_preview.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppInjector.setUpGetIt();
  EasyLocalization.ensureInitialized();
  SystemUIHelper.configureSystemUI();
  Bloc.observer = AppBlocObserver();
  runApp(
    EasyLocalization(
      supportedLocales: L10n.all,
      path: L10n.languagePath,
      saveLocale: true,
      startLocale: L10n.arabic,
      fallbackLocale: L10n.arabic,
      child: const ClassatApp(),
      // child: DevicePreview(
      //   enabled: !kReleaseMode,
      //   builder: (context) {
      //     return const  MyApp();
      //   },
      // ),
    ),
  );
}

// flutter build apk --release --no-tree-shake-icons
// dart run build_runner build --delete-conflicting-outputs
