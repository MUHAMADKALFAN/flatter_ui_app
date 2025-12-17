import 'package:flutter/material.dart';

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration.zero, () {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
    });

    return const Scaffold(
      body: Center(child: Text("Logged out")),
    );
  }
}
