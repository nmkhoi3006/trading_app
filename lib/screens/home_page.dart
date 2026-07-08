import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/provider/auth_provider.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A140C),
        elevation: 0,
        toolbarHeight: 100,

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),

        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, color: Color(0xFFF5D98A), size: 32),
        ),

        title: Text(
          auth.user?.displayName ?? "",
          style: TextStyle(
            color: Color(0xFFF5D98A),
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFFF5D98A),
              size: 30,
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: () => throw Exception(),
              child: const Text("Throw Test Exception"),
            ),
          ],
        ),
      ),
    );
  }
}
