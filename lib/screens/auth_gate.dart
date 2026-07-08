import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradding_app/provider/auth_provider.dart';
import 'package:tradding_app/screens/login_page.dart';
import 'package:tradding_app/screens/main_page.dart';

class _AuthGateState extends State<AuthGate> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AuthProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.isInitializing) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (auth.isLoggedIn) {
      return MainPage();
    }

    return const LoginPage();
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _AuthGateState();
  }
}
