import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradding_app/core/routing/app_routes_const.dart';
import 'package:tradding_app/provider/auth_provider.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _startApp();
  }

  Future<void> _startApp() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();

    if (authProvider.isLoggedIn) {
      Navigator.pushReplacementNamed(context, AppRoutesConst.home);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutesConst.login);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff111418),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),

            /// Logo
            Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                color: const Color(0xff2C2413),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.show_chart_rounded,
                color: Color(0xffF6C945),
                size: 42,
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              "Portfolio",
              style: TextStyle(
                color: Color(0xffF6E4B2),
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: -.5,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "INSTITUTIONAL TRADING",
              style: TextStyle(
                color: Colors.white38,
                letterSpacing: 1.6,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 80),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 70),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (_, __) {
                  return LinearProgressIndicator(
                    value: _controller.value,
                    backgroundColor: Colors.white10,
                    color: const Color(0xffE8BE3C),
                    minHeight: 2,
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Finalizing workspace configuration...",
              style: TextStyle(color: Colors.white38, fontSize: 13),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.lock_outline, color: Colors.white24, size: 14),
                  SizedBox(width: 6),
                  Text(
                    "SECURE CLOUD NODE V4.2.0",
                    style: TextStyle(
                      color: Colors.white24,
                      letterSpacing: 1.8,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
