import 'package:flutter/material.dart';
import 'package:screen_protector/screen_protector.dart'; 
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  
  @override
  void initState() {
    super.initState();
    _disableSecureMode(); 
  }

  Future<void> _disableSecureMode() async {
    await ScreenProtector.preventScreenshotOff(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login (Capturas Permitidas)")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_open, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text("Ingresa tus datos"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
              child: const Text("Iniciar Sesión"),
            )
          ],
        ),
      ),
    );
  }
}