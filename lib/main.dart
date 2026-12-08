
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:futzera_app/app/core/bindings/application_binding.dart';
import 'package:futzera_app/app/routes/auth_routers.dart';
import 'package:futzera_app/app/routes/home_routers.dart';
import 'package:futzera_app/app/routes/splash_routers.dart';
import 'package:get/get.dart';
import 'package:futzera_app/app/core/ui/app_theme.dart';
import 'package:get_storage/get_storage.dart';
 



Future <void> main() async {
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    print('Tema configurado: ${AppTheme.dark.colorScheme.onSurface}');
print('Texto configurado: ${AppTheme.dark.textTheme.bodyMedium?.color}');
    return GetMaterialApp(

     


    debugShowCheckedModeBanner: false,
    
  

  locale: const Locale('pt', 'BR'),

  supportedLocales: const [
    Locale('pt', 'BR'),
    Locale('en', 'US'),
  ],

  localizationsDelegates:  [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  

      initialBinding: ApplicationBinding(),
      theme: AppTheme.dark,
      getPages: [...SplashRouters.routes, ...AuthRouters.routes, ...HomeRouters.routers],
    );
  }
}
