import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key}); // disarankan tambahkan key

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue, // gunakan Scaffold agar aman untuk layar penuh
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0), // beri sedikit padding
          child: SizedBox(
            width: 200,
            height: 100,
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
