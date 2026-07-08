import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:tradding_app/core/routes/app_routes.dart';
import 'package:tradding_app/data/repository/auth_repository.dart';
import 'package:tradding_app/firebase_options.dart';
import 'package:tradding_app/provider/auth_provider.dart';
import 'package:tradding_app/screens/auth_gate.dart';
import 'package:tradding_app/screens/login_page.dart';
import 'package:tradding_app/screens/main_page.dart';
import 'package:tradding_app/screens/sign_up_page.dart';
import 'package:tradding_app/screens/splash.dart';
import 'package:tradding_app/services/auth_service.dart';
import 'package:tradding_app/services/remember_me_service.dart';
import 'package:tradding_app/services/share_ref_service.dart';
import 'core/theme/app_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  final repository = AuthRepository(
    service: AuthService.instance,
    pref: SharedPrefService(),
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(repository)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutesConst.splash,

      routes: {
        AppRoutesConst.splash: (_) => const SplashPage(),

        AppRoutesConst.login: (_) => const LoginPage(),

        AppRoutesConst.signUp: (_) => const SignUpPage(),

        AppRoutesConst.home: (_) => MainPage(),
      },
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.dark,
    );
  }
}
