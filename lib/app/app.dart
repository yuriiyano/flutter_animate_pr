import 'package:flutter/material.dart';

import 'package:easy_localization/easy_localization.dart';

import 'package:stx_animations/router/index.dart';
import 'package:stx_animations/services/index.dart';
import 'package:stx_animations/styles/index.dart';
import 'package:stx_animations/widgets/index.dart';
import 'app_state_wrapper.dart';

class StxAnimations extends StatelessWidget {
  StxAnimations({super.key});

  final _appRouter = getIt<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return AppStateWrapper(
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.getAppTheme(context),
        builder: (context, child) {
          return AppUpgraderDialog(
            navigatorKey: _appRouter.navigatorKey,
            child: child,
          );
        },
        routerConfig: _appRouter.config(
          navigatorObservers: () => [RouterObserver(LoggerService.instance)],
        ),
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
      ),
    );
  }
}
